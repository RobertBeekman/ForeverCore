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

// Classic 1.60: Jarien (16101) and Sothos (16102), Dungeon Set 2 summoned pair on the Crimson Throne in Stratholme
// (DungeonEncounter 3760, new in client 71346). Summoned by the Brazier of Beckoning (item 22051, spell 27191) through
// Jarien and Sothos Trigger 16046.
//
// Flow: the pair talk for 12 s (passive, not attackable), then fight. When one dies it leaves its spirit (friendly,
// 16103 / 16104) and the other casts Vengeance (27650). When both are dead the spirits thank the group and the
// "Jarien/Sothos Winner Box" (spell 27645 in the client = Large Solid Chest 153464) appears on the throne.
//
// BEST GUESS: no live capture of this fight exists yet. Spells are the pair's client spells; texts are the client
// broadcast texts; timers follow the classic-era fight write-ups (AzerothCore's script, GPL-2, facts only). Replace
// with live timers once a kill is captured.

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "GameObject.h"
#include "Log.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"

namespace
{
    enum ClassicJarienSothosData : uint32
    {
        NPC_JARIEN              = 16101,
        NPC_SOTHOS              = 16102,
        NPC_SPIRIT_OF_JARIEN    = 16103,
        NPC_SPIRIT_OF_SOTHOS    = 16104,

        GO_WINNER_BOX           = 153464,   // spell 27645 "Summon Jarien/Sothos Winner Box"

        // Jarien
        SPELL_MORTAL_STRIKE     = 16856,
        SPELL_SHADOW_SHOCK      = 22575,
        SPELL_CRIPPLE           = 20812,
        SPELL_CLEAVE            = 15284,

        // Sothos
        SPELL_SHIELD_CHARGE     = 15749,
        SPELL_SHIELD_SLAM       = 15655,
        SPELL_SHIELD_BLOCK      = 12169,
        SPELL_SHADOW_BOLT_VOLLEY = 27646,
        SPELL_FEAR              = 27641,

        // both
        SPELL_VENGEANCE         = 27650,

        // Jarien texts
        SAY_JARIEN_HELLO        = 0,    // "Hello, brother."
        SAY_JARIEN_INTERLOPERS  = 1,    // "Would-be interlopers, I'm afraid."
        SAY_JARIEN_YES          = 2,    // "Yes, we shall!"
        EMOTE_JARIEN_VENGEANCE  = 3,

        // Sothos texts
        SAY_SOTHOS_HELLO        = 0,    // "Hello, sister. What have we here?"
        SAY_SOTHOS_SLAY         = 1,    // "Shall we slay them for the impertinence of disturbing our sleep?"
        EMOTE_SOTHOS_VENGEANCE  = 2,

        // spirit text
        SAY_SPIRIT_THANKS       = 0,

        ACTION_PARTNER_DIED     = 1
    };

    enum ClassicJarienSothosEvents : uint32
    {
        EVENT_TALK_1 = 1,
        EVENT_TALK_2,
        EVENT_TALK_3,
        EVENT_FIGHT,

        EVENT_SHADOW_SHOCK,
        EVENT_CLEAVE,
        EVENT_CRIPPLE,
        EVENT_MORTAL_STRIKE,

        EVENT_FEAR,
        EVENT_SHADOW_BOLT_VOLLEY,
        EVENT_SHIELD_CHARGE,
        EVENT_SHIELD_BLOCK,
        EVENT_SHIELD_SLAM
    };

    constexpr float PARTNER_SEARCH_RANGE = 200.0f;
    constexpr Seconds WINNER_BOX_DESPAWN = 30min;

    // the throne, where the trigger stands (vanilla chest spot)
    Position const WinnerBoxPos = { 3423.39f, -3055.57f, 136.498f, 5.7074f };
}

struct classic_boss_jarien_sothos_base : public ScriptedAI
{
    classic_boss_jarien_sothos_base(Creature* creature, bool isJarien) : ScriptedAI(creature), _isJarien(isJarien), _introDone(false) { }

    uint32 PartnerEntry() const { return _isJarien ? NPC_SOTHOS : NPC_JARIEN; }
    uint32 SpiritEntry() const { return _isJarien ? NPC_SPIRIT_OF_JARIEN : NPC_SPIRIT_OF_SOTHOS; }

    void IsSummonedBy(WorldObject* /*summoner*/) override
    {
        // Talk first, fight after: nobody can hit them during the 12 s conversation
        me->SetReactState(REACT_PASSIVE);
        me->SetUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        me->SetImmuneToPC(true);

        _introEvents.Reset();
        if (_isJarien)
        {
            Talk(SAY_JARIEN_HELLO);
            _introEvents.ScheduleEvent(EVENT_TALK_2, 6s);   // "Would-be interlopers"
            _introEvents.ScheduleEvent(EVENT_TALK_3, 12s);  // "Yes, we shall!"
        }
        else
        {
            _introEvents.ScheduleEvent(EVENT_TALK_1, 3s);   // "Hello, sister."
            _introEvents.ScheduleEvent(EVENT_TALK_2, 9s);   // "Shall we slay them"
        }
        _introEvents.ScheduleEvent(EVENT_FIGHT, 12s);
    }

    void Reset() override
    {
        _events.Reset();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        if (_isJarien)
        {
            _events.ScheduleEvent(EVENT_CLEAVE, 3s);
            _events.ScheduleEvent(EVENT_SHADOW_SHOCK, 5s);
            _events.ScheduleEvent(EVENT_MORTAL_STRIKE, 10s);
            _events.ScheduleEvent(EVENT_CRIPPLE, 11s);
        }
        else
        {
            _events.ScheduleEvent(EVENT_SHIELD_BLOCK, 3s);
            _events.ScheduleEvent(EVENT_SHIELD_SLAM, 4s);
            _events.ScheduleEvent(EVENT_SHADOW_BOLT_VOLLEY, 9s);
            _events.ScheduleEvent(EVENT_FEAR, 10s);
            _events.ScheduleEvent(EVENT_SHIELD_CHARGE, 15s);
        }

        // they fight as one: pulling one pulls the other
        if (Creature* partner = me->FindNearestCreature(PartnerEntry(), PARTNER_SEARCH_RANGE, true))
            if (!partner->IsInCombat() && partner->IsAIEnabled() && partner->GetReactState() != REACT_PASSIVE)
                if (Unit* victim = me->GetVictim())
                    partner->AI()->AttackStart(victim);
    }

    void DoAction(int32 action) override
    {
        if (action != ACTION_PARTNER_DIED || !me->IsAlive())
            return;

        DoCastSelf(SPELL_VENGEANCE, true);
        // the partner just died: alive = false finds the corpse for the emote's $n
        Creature* partner = me->FindNearestCreature(PartnerEntry(), PARTNER_SEARCH_RANGE, false);
        Talk(_isJarien ? EMOTE_JARIEN_VENGEANCE : EMOTE_SOTHOS_VENGEANCE, partner);
    }

    void JustDied(Unit* /*killer*/) override
    {
        me->SummonCreature(SpiritEntry(), me->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, 5min);

        // FindNearestCreature(..., alive = true) only finds a LIVING partner (alive = false would find only dead ones)
        if (Creature* partner = me->FindNearestCreature(PartnerEntry(), PARTNER_SEARCH_RANGE, true))
        {
            partner->AI()->DoAction(ACTION_PARTNER_DIED);
            TC_LOG_INFO("scripts", "[t05] {} died first, partner {} gets Vengeance", me->GetName(), partner->GetName());
            return;
        }

        // both dead: the spirits thank the group and the chest appears
        for (uint32 spiritEntry : { uint32(NPC_SPIRIT_OF_JARIEN), uint32(NPC_SPIRIT_OF_SOTHOS) })
        {
            if (Creature* spirit = me->FindNearestCreature(spiritEntry, PARTNER_SEARCH_RANGE, true))
            {
                spirit->AI()->Talk(SAY_SPIRIT_THANKS);
                spirit->DespawnOrUnsummon(30s);
            }
        }

        GameObject* box = me->SummonGameObject(GO_WINNER_BOX, WinnerBoxPos, QuaternionData::fromEulerAnglesZYX(WinnerBoxPos.GetOrientation(), 0.0f, 0.0f),
            WINNER_BOX_DESPAWN, GO_SUMMON_TIMED_DESPAWN);
        TC_LOG_INFO("scripts", "[t05] Jarien and Sothos both dead, winner box {}", box ? "summoned" : "FAILED");
    }

    void UpdateAI(uint32 diff) override
    {
        if (!_introDone)
            UpdateIntro(diff);

        if (!UpdateVictim())
            return;

        _events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_CLEAVE:
                    DoCastVictim(SPELL_CLEAVE);
                    _events.Repeat(10s);
                    break;
                case EVENT_SHADOW_SHOCK:
                    DoCastVictim(SPELL_SHADOW_SHOCK);
                    _events.Repeat(10s, 12s);
                    break;
                case EVENT_MORTAL_STRIKE:
                    DoCastVictim(SPELL_MORTAL_STRIKE);
                    _events.Repeat(15s);
                    break;
                case EVENT_CRIPPLE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 30.0f, true))
                        DoCast(target, SPELL_CRIPPLE);
                    _events.Repeat(30s);
                    break;
                case EVENT_SHIELD_BLOCK:
                    DoCastSelf(SPELL_SHIELD_BLOCK);
                    _events.Repeat(10s, 12s);
                    break;
                case EVENT_SHIELD_SLAM:
                    DoCastVictim(SPELL_SHIELD_SLAM);
                    _events.Repeat(14s);
                    break;
                case EVENT_SHADOW_BOLT_VOLLEY:
                    DoCastAOE(SPELL_SHADOW_BOLT_VOLLEY);
                    _events.Repeat(10s, 11s);
                    break;
                case EVENT_FEAR:
                    DoCastAOE(SPELL_FEAR);
                    _events.Repeat(18s, 20s);
                    break;
                case EVENT_SHIELD_CHARGE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 25.0f, true))
                        DoCast(target, SPELL_SHIELD_CHARGE);
                    _events.Repeat(15s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void UpdateIntro(uint32 diff)
    {
        _introEvents.Update(diff);
        while (uint32 eventId = _introEvents.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_TALK_1:
                    Talk(SAY_SOTHOS_HELLO);
                    break;
                case EVENT_TALK_2:
                    Talk(_isJarien ? SAY_JARIEN_INTERLOPERS : SAY_SOTHOS_SLAY);
                    break;
                case EVENT_TALK_3:
                    Talk(SAY_JARIEN_YES);
                    break;
                case EVENT_FIGHT:
                    _introDone = true;
                    me->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
                    me->SetImmuneToPC(false);
                    me->SetReactState(REACT_AGGRESSIVE);
                    if (Player* player = me->SelectNearestPlayer(40.0f))
                        AttackStart(player);
                    TC_LOG_INFO("scripts", "[t05] {} intro done, fighting", me->GetName());
                    break;
                default:
                    break;
            }
        }
    }

    EventMap _events;
    EventMap _introEvents;
    bool _isJarien;
    bool _introDone;
};

struct classic_boss_jarien : public classic_boss_jarien_sothos_base
{
    classic_boss_jarien(Creature* creature) : classic_boss_jarien_sothos_base(creature, true) { }
};

struct classic_boss_sothos : public classic_boss_jarien_sothos_base
{
    classic_boss_sothos(Creature* creature) : classic_boss_jarien_sothos_base(creature, false) { }
};

void AddSC_classic_boss_jarien_and_sothos()
{
    RegisterCreatureAI(classic_boss_jarien);
    RegisterCreatureAI(classic_boss_sothos);
}
