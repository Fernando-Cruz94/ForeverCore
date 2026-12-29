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
//   - while its owner stands still inside the bag's area they cast Well-Rested Tracking Aura 429960 (a stack of Well-Rested every
//     minute, and its visual) and Resting 1331671 on themselves, and lie down;
//   - moving takes both auras off. Stopping again inside the bag puts them back, without having to leave it first;
//   - leaving the bag takes both off. Well-Rested itself stays.
// The resting state is the tavern action of the area trigger (world SQL 2026_12_28_60).

#include "ScriptMgr.h"
#include "AreaTrigger.h"
#include "AreaTriggerAI.h"
#include "Player.h"

enum CozySleepingBag
{
    SPELL_WELL_RESTED_TRACKING_AURA = 429960,
    SPELL_COZY_BAG_RESTING          = 1331671
};

// 30821 (area trigger 34297)
struct classic_at_cozy_sleeping_bag : AreaTriggerAI
{
    using AreaTriggerAI::AreaTriggerAI;

    void OnUpdate(uint32 /*diff*/) override
    {
        Unit* caster = at->GetCaster();
        Player* owner = caster ? caster->ToPlayer() : nullptr;
        if (!owner || !at->GetInsideUnits().contains(owner->GetGUID()) || owner->HasAura(SPELL_WELL_RESTED_TRACKING_AURA))
            return;

        // the tracking aura ends on movement, damage, mounting and combat: Resting ends with it
        owner->RemoveAurasDueToSpell(SPELL_COZY_BAG_RESTING);

        if (!owner->IsAlive() || owner->isMoving() || owner->IsInCombat() || owner->IsMounted())
            return;

        owner->CastSpell(owner, SPELL_WELL_RESTED_TRACKING_AURA, true);
        owner->CastSpell(owner, SPELL_COZY_BAG_RESTING, true);
        owner->SetStandState(UNIT_STAND_STATE_SLEEP);
    }

    void OnUnitExit(Unit* unit, AreaTriggerExitReason /*reason*/) override
    {
        if (unit->GetGUID() != at->GetCasterGuid())
            return;

        unit->RemoveAurasDueToSpell(SPELL_WELL_RESTED_TRACKING_AURA);
        unit->RemoveAurasDueToSpell(SPELL_COZY_BAG_RESTING);

        if (unit->GetStandState() == UNIT_STAND_STATE_SLEEP)
            unit->SetStandState(UNIT_STAND_STATE_STAND);
    }
};

void AddSC_classic_cozy_sleeping_bag()
{
    RegisterAreaTriggerAI(classic_at_cozy_sleeping_bag);
}
