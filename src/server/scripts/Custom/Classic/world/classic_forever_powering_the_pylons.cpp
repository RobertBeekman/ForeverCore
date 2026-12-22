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

// Classic 1.60 (WoW Forever): 96018 Powering the Pylons (Mordent Evenshade, Shen'dralas).
// With the Mana Sieve (255662) from the temple, run into the mana orbs the Unstable Mana Rifts (264149) throw out to
// collect Coalesced Mana Crystals (255667), then use the Pile of Pylon Parts (1289727) at the two pylons (their credits
// are in sql/custom/world/2026_11_27_20). The rift's own client aura 1291644 throws the orbs: every 3 s it fires 1291646,
// a missile to a random spot 5-15 yd away that makes area trigger 39986 (spell 1291647) for 4 s. A rift lives as long as
// that aura (5 minutes) and comes back 2 minutes later; it heals itself (the aura's second effect) and never fights.
// Spawns and the area trigger rows: sql/custom/world/2026_12_11_20_world_forever_powering_the_pylons.sql.

#include "ScriptMgr.h"
#include "AreaTrigger.h"
#include "AreaTriggerAI.h"
#include "Creature.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptedCreature.h"

enum PoweringThePylons
{
    QUEST_POWERING_THE_PYLONS       = 96018,
    ITEM_MANA_SIEVE                 = 255662,
    ITEM_COALESCED_MANA_CRYSTAL     = 255667,
    SPELL_UNSTABLE_MANA_RIFT        = 1291644
};

// Four crystals for each pylon (player comments); more is never needed. ESTIMATED.
static constexpr uint32 MaxCrystalsCarried = 8;
// The rift floats this high over the ground.
static constexpr float RiftHover = 1.5f;

struct classic_npc_forever_unstable_mana_rift : public ScriptedAI
{
    classic_npc_forever_unstable_mana_rift(Creature* creature) : ScriptedAI(creature) { }

    void JustAppeared() override
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetDisableGravity(true);
        me->SetControlled(true, UNIT_STATE_ROOT);

        // The spawn height is only a starting point (no height data for the Wowhead pins): put the rift over the ground
        // below it once, and keep that as its home.
        if (!_placed)
        {
            _placed = true;
            float x = me->GetPositionX();
            float y = me->GetPositionY();
            float ground = me->GetMap()->GetHeight(me->GetPhaseShift(), x, y, me->GetPositionZ() + 25.0f, true, 60.0f);
            if (ground > INVALID_HEIGHT)
            {
                float spawnZ = me->GetPositionZ();
                Position home(x, y, ground + RiftHover, me->GetOrientation());
                me->GetMap()->CreatureRelocation(me, home.GetPositionX(), home.GetPositionY(), home.GetPositionZ(), home.GetOrientation());
                me->SetHomePosition(home);
                TC_LOG_INFO("scripts.ai", "Unstable Mana Rift {} placed at {:.2f} {:.2f} {:.2f} (spawn z {:.2f})",
                    me->GetSpawnId(), x, y, home.GetPositionZ(), spawnZ);
            }
        }

        me->CastSpell(me, SPELL_UNSTABLE_MANA_RIFT, true);
        _aura = true;
    }

    void AttackStart(Unit* /*who*/) override { }

    void UpdateAI(uint32 /*diff*/) override
    {
        // The rift collapses when its aura runs out (5 minutes); the spawn brings it back after its respawn time.
        if (_aura && !me->HasAura(SPELL_UNSTABLE_MANA_RIFT))
        {
            _aura = false;
            me->DespawnOrUnsummon();
        }
    }

private:
    bool _placed = false;
    bool _aura = false;
};

// A mana orb: the first player on the quest who runs into it holding the Mana Sieve gets a Coalesced Mana Crystal and the
// orb is gone.
struct classic_at_forever_unstable_mana_orb : AreaTriggerAI
{
    explicit classic_at_forever_unstable_mana_orb(AreaTrigger* areaTrigger) : AreaTriggerAI(areaTrigger) { }

    void OnUnitEnter(Unit* unit) override
    {
        if (_taken)
            return;

        Player* player = unit->ToPlayer();
        if (!player || player->GetQuestStatus(QUEST_POWERING_THE_PYLONS) != QUEST_STATUS_INCOMPLETE)
            return;

        if (!player->HasItemCount(ITEM_MANA_SIEVE, 1) || player->HasItemCount(ITEM_COALESCED_MANA_CRYSTAL, MaxCrystalsCarried))
            return;

        ItemPosCountVec dest;
        if (player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, ITEM_COALESCED_MANA_CRYSTAL, 1) != EQUIP_ERR_OK)
            return;

        if (Item* item = player->StoreNewItem(dest, ITEM_COALESCED_MANA_CRYSTAL, true))
            player->SendNewItem(item, 1, true, false);

        _taken = true;
        at->Remove();
    }

private:
    bool _taken = false;
};

void AddSC_classic_forever_powering_the_pylons()
{
    RegisterCreatureAI(classic_npc_forever_unstable_mana_rift);
    RegisterAreaTriggerAI(classic_at_forever_unstable_mana_orb);
}
