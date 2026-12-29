/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Cozy Sleeping Bag 211527 (Unroll Bag 429961), as in a capture of the live realm (client 1.60.1.71619):
//   - while its owner stands still on the bag they cast Well-Rested Tracking Aura 429960 (a stack of Well-Rested every minute, and
//     its visual) and Resting 1331671 on themselves, and lie down;
//   - moving takes both auras off. Stopping again on the bag puts them back, without having to leave it first;
//   - leaving the bag takes both off. Well-Rested itself stays;
//   - the owner is in a resting state from entering the bag until leaving it.
// The bag's 1.5 yards are measured to the middle of the player: on live a player standing 1.55 yards away does not rest. The area
// trigger's own search adds the player's combat reach (another 1.5 yards), so the distance is checked here.
// The area trigger, the bag creature's flags and the script names are in World 2027_01_21_09.

#include "ScriptMgr.h"
#include "AreaTrigger.h"
#include "AreaTriggerAI.h"
#include "DB2Stores.h"
#include "Player.h"
#include "RestMgr.h"
#include "SpellScript.h"

enum CozySleepingBag
{
    SPELL_WELL_RESTED_TRACKING_AURA = 429960,
    SPELL_COZY_BAG_RESTING          = 1331671
};

static constexpr float CozySleepingBagRadius = 1.5f;

// 30821 (area trigger 34297)
struct classic_at_cozy_sleeping_bag : AreaTriggerAI
{
    using AreaTriggerAI::AreaTriggerAI;

    void OnUpdate(uint32 /*diff*/) override
    {
        Unit* caster = at->GetCaster();
        Player* owner = caster ? caster->ToPlayer() : nullptr;
        if (!owner)
            return;

        if (!at->GetInsideUnits().contains(owner->GetGUID()) || owner->GetExactDist(at) > CozySleepingBagRadius)
        {
            LeaveBag(owner);
            return;
        }

        if (!_ownerOnBag)
        {
            _ownerOnBag = true;
            owner->GetRestMgr().SetInnTrigger(InnAreaTrigger{ .IsDBC = false });
            owner->GetRestMgr().SetRestFlag(REST_FLAG_IN_TAVERN);
        }

        if (owner->HasAura(SPELL_WELL_RESTED_TRACKING_AURA))
            return;

        // the tracking aura ends on movement, damage, mounting and combat: Resting ends with it
        owner->RemoveAurasDueToSpell(SPELL_COZY_BAG_RESTING);

        // the core stands a player up on a direct hit only: a miss or periodic damage would leave them lying in combat
        if (owner->IsInCombat() && owner->GetStandState() == UNIT_STAND_STATE_SLEEP)
            owner->SetStandState(UNIT_STAND_STATE_STAND);

        if (!owner->IsAlive() || owner->isMoving() || owner->IsInCombat() || owner->IsMounted())
            return;

        owner->CastSpell(owner, SPELL_WELL_RESTED_TRACKING_AURA, true);
        owner->CastSpell(owner, SPELL_COZY_BAG_RESTING, true);
        owner->SetStandState(UNIT_STAND_STATE_SLEEP);
    }

    // also called when the bag expires
    void OnUnitExit(Unit* unit, AreaTriggerExitReason /*reason*/) override
    {
        if (unit->GetGUID() == at->GetCasterGuid())
            if (Player* owner = unit->ToPlayer())
                LeaveBag(owner);
    }

private:
    void LeaveBag(Player* owner)
    {
        if (!_ownerOnBag)
            return;

        _ownerOnBag = false;
        owner->GetRestMgr().SetInnTrigger(std::nullopt);
        owner->GetRestMgr().RemoveRestFlag(REST_FLAG_IN_TAVERN);
        owner->RemoveAurasDueToSpell(SPELL_WELL_RESTED_TRACKING_AURA);
        owner->RemoveAurasDueToSpell(SPELL_COZY_BAG_RESTING);

        if (owner->GetStandState() == UNIT_STAND_STATE_SLEEP)
            owner->SetStandState(UNIT_STAND_STATE_STAND);
    }

    bool _ownerOnBag = false;
};

// 429961 - Unroll Bag
// The bag cannot be placed where the player is already in a rested area, like cities and inns (player reports). The capitals are
// checked on their own too: an enemy capital gives no resting state.
class classic_spell_unroll_bag : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_CAST_OK;

        AreaTableEntry const* zone = sAreaTableStore.LookupEntry(player->GetZoneId());
        bool const isInCapital = zone && zone->GetFlags().HasFlag(AreaFlags::LinkedChat);
        if (isInCapital || player->HasPlayerFlag(PLAYER_FLAGS_RESTING))
            return SPELL_FAILED_NOT_HERE;

        return SPELL_CAST_OK;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(classic_spell_unroll_bag::CheckCast);
    }
};

void AddSC_classic_cozy_sleeping_bag()
{
    RegisterSpellScript(classic_spell_unroll_bag);
    RegisterAreaTriggerAI(classic_at_cozy_sleeping_bag);
}
