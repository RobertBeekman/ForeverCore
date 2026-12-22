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

// Classic 1.60: Mor Grayhoof (16080), Dungeon Set 2 summoned boss in Blackrock Spire (DungeonEncounter 3761, new in
// client 71346). Summoned by the Brazier of Beckoning (item 22049, spell 27184) through Mor Grayhoof Trigger 16044.
//
// BEST GUESS: no live capture of this fight exists yet. Spell ids are the boss's own client spells (27527-27567 range,
// all present in the client); the form order (caster, bear at 75%, cat at 50%, faerie dragon at 25%) and timers follow
// the classic-era fight write-ups (AzerothCore's script, GPL-2, used for facts only). Replace with live timers once
// a kill is captured.

#include "ScriptMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "Log.h"
#include "ScriptedCreature.h"
#include "SpellInfo.h"
#include "SpellScript.h"

namespace
{
    enum ClassicMorGrayhoofData : uint32
    {
        // caster form
        SPELL_HURRICANE          = 27530,
        SPELL_MOONFIRE           = 27737,
        SPELL_SHOCK              = 15605,
        SPELL_HEALING_TOUCH      = 27527,
        SPELL_REJUVENATION       = 27532,

        // bear form (75%)
        SPELL_BEAR_FORM          = 27543,
        SPELL_DEMORALIZING_ROAR  = 27551,
        SPELL_MAUL               = 27553,
        SPELL_SWIPE              = 27554,

        // cat form (50%)
        SPELL_CAT_FORM           = 27545,
        SPELL_SHRED              = 27555,
        SPELL_RAKE               = 27556,
        SPELL_FEROCIOUS_BITE     = 27557,

        // faerie dragon form (25%)
        SPELL_FAERIE_DRAGON_FORM = 27546,
        SPELL_ARCANE_EXPLOSION   = 22271,
        SPELL_REFLECTION         = 27564,
        SPELL_CHAIN_LIGHTNING    = 27567,
        SPELL_SLEEP              = 20663,

        SAY_AGGRO                = 0,
        SAY_DEATH                = 1
    };

    enum ClassicMorGrayhoofForm : uint8
    {
        FORM_CASTER = 0,
        FORM_BEAR,
        FORM_CAT,
        FORM_FAERIE_DRAGON
    };

    enum ClassicMorGrayhoofEvents : uint32
    {
        EVENT_MOONFIRE = 1,
        EVENT_SHOCK,
        EVENT_HURRICANE,
        EVENT_SELF_HEAL,
        EVENT_MAUL,
        EVENT_SWIPE,
        EVENT_DEMORALIZING_ROAR,
        EVENT_SHRED,
        EVENT_RAKE,
        EVENT_FEROCIOUS_BITE,
        EVENT_ARCANE_EXPLOSION,
        EVENT_REFLECTION,
        EVENT_CHAIN_LIGHTNING,
        EVENT_SLEEP
    };
}

struct classic_boss_mor_grayhoof : public ScriptedAI
{
    classic_boss_mor_grayhoof(Creature* creature) : ScriptedAI(creature), _form(FORM_CASTER) { }

    void Reset() override
    {
        _events.Reset();
        _form = FORM_CASTER;
        me->RemoveAurasDueToSpell(SPELL_BEAR_FORM);
        me->RemoveAurasDueToSpell(SPELL_CAT_FORM);
        me->RemoveAurasDueToSpell(SPELL_FAERIE_DRAGON_FORM);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        Talk(SAY_AGGRO);
        _events.ScheduleEvent(EVENT_MOONFIRE, 2s, 4s);
        _events.ScheduleEvent(EVENT_SHOCK, 6s, 8s);
        _events.ScheduleEvent(EVENT_HURRICANE, 12s, 15s);
        _events.ScheduleEvent(EVENT_SELF_HEAL, 10s);
    }

    void JustDied(Unit* /*killer*/) override
    {
        Talk(SAY_DEATH);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (damage >= me->GetHealth())
            return;

        float const pctAfter = float(me->GetHealth() - damage) * 100.0f / float(me->GetMaxHealth());

        if (_form == FORM_CASTER && pctAfter < 75.0f)
            Shift(FORM_BEAR);
        else if (_form == FORM_BEAR && pctAfter < 50.0f)
            Shift(FORM_CAT);
        else if (_form == FORM_CAT && pctAfter < 25.0f)
            Shift(FORM_FAERIE_DRAGON);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_MOONFIRE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                        DoCast(target, SPELL_MOONFIRE);
                    _events.Repeat(8s, 12s);
                    break;
                case EVENT_SHOCK:
                    DoCastVictim(SPELL_SHOCK);
                    _events.Repeat(10s, 14s);
                    break;
                case EVENT_HURRICANE:
                    DoCastAOE(SPELL_HURRICANE);
                    _events.Repeat(20s, 25s);
                    break;
                case EVENT_SELF_HEAL:
                    if (HealthBelowPct(90) && !me->HasAura(SPELL_REJUVENATION))
                        DoCastSelf(SPELL_REJUVENATION);
                    else if (HealthBelowPct(80))
                        DoCastSelf(SPELL_HEALING_TOUCH);
                    _events.Repeat(12s, 16s);
                    break;
                case EVENT_DEMORALIZING_ROAR:
                    DoCastAOE(SPELL_DEMORALIZING_ROAR);
                    _events.Repeat(25s, 30s);
                    break;
                case EVENT_MAUL:
                    DoCastVictim(SPELL_MAUL);
                    _events.Repeat(5s, 7s);
                    break;
                case EVENT_SWIPE:
                    DoCastVictim(SPELL_SWIPE);
                    _events.Repeat(8s, 10s);
                    break;
                case EVENT_SHRED:
                    DoCastVictim(SPELL_SHRED);
                    _events.Repeat(6s, 8s);
                    break;
                case EVENT_RAKE:
                    DoCastVictim(SPELL_RAKE);
                    _events.Repeat(12s, 15s);
                    break;
                case EVENT_FEROCIOUS_BITE:
                    DoCastVictim(SPELL_FEROCIOUS_BITE);
                    _events.Repeat(10s, 12s);
                    break;
                case EVENT_ARCANE_EXPLOSION:
                    DoCastAOE(SPELL_ARCANE_EXPLOSION);
                    _events.Repeat(8s, 12s);
                    break;
                case EVENT_REFLECTION:
                    DoCastSelf(SPELL_REFLECTION);
                    _events.Repeat(20s, 25s);
                    break;
                case EVENT_CHAIN_LIGHTNING:
                    DoCastVictim(SPELL_CHAIN_LIGHTNING);
                    _events.Repeat(7s, 10s);
                    break;
                case EVENT_SLEEP:
                    // Sleep goes on someone other than the tank when there is anyone else to pick
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 1, 30.0f, true))
                        DoCast(target, SPELL_SLEEP);
                    _events.Repeat(15s, 20s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void Shift(ClassicMorGrayhoofForm form)
    {
        _form = form;
        me->InterruptNonMeleeSpells(false);
        _events.Reset();

        switch (form)
        {
            case FORM_BEAR:
                DoCastSelf(SPELL_BEAR_FORM, true);
                _events.ScheduleEvent(EVENT_DEMORALIZING_ROAR, 1s);
                _events.ScheduleEvent(EVENT_MAUL, 3s);
                _events.ScheduleEvent(EVENT_SWIPE, 5s);
                break;
            case FORM_CAT:
                me->RemoveAurasDueToSpell(SPELL_BEAR_FORM);
                DoCastSelf(SPELL_CAT_FORM, true);
                _events.ScheduleEvent(EVENT_SHRED, 2s);
                _events.ScheduleEvent(EVENT_RAKE, 4s);
                _events.ScheduleEvent(EVENT_FEROCIOUS_BITE, 8s);
                break;
            case FORM_FAERIE_DRAGON:
                me->RemoveAurasDueToSpell(SPELL_CAT_FORM);
                DoCastSelf(SPELL_FAERIE_DRAGON_FORM, true);
                _events.ScheduleEvent(EVENT_REFLECTION, 1s);
                _events.ScheduleEvent(EVENT_ARCANE_EXPLOSION, 4s);
                _events.ScheduleEvent(EVENT_CHAIN_LIGHTNING, 6s);
                _events.ScheduleEvent(EVENT_SLEEP, 10s);
                break;
            default:
                break;
        }

        TC_LOG_INFO("scripts", "[t05] Mor Grayhoof {} shifts to form {} at {:.1f}%", me->GetGUID().ToString(), uint32(form), me->GetHealthPct());
    }

    EventMap _events;
    ClassicMorGrayhoofForm _form;
};

// 27184 / 27190 / 27191 / 27201 / 27202 / 27203 - the Dungeon Set 2 "Summon ... DND" brazier spells.
// Effect 0 puts the brazier object down, effect 1 (dummy, nearby entry from conditions) hits the boss's trigger, whose SmartAI
// summons the boss on that spell hit. The first dev run (t05-1209) showed the brazier landing for Mor Grayhoof and Isalien
// while their triggers never reacted: this logs which trigger effect 1 picked and that the hit landed, one Server.log line each.
class classic_spell_t05_brazier_summon : public SpellScript
{
    // On dev (r2) the Jarien and Sothos trigger was picked and hit, but the Mor Grayhoof and Isalien triggers were picked and
    // never hit. Spell::AddUnitTarget drops a picked target silently, so this logs each check it makes, in its order.
    void LogTarget(WorldObject*& target)
    {
        WorldObject* caster = GetCaster();
        Unit* unit = target ? target->ToUnit() : nullptr;
        if (!unit)
        {
            TC_LOG_INFO("scripts", "[t05] spell {} by {} picked trigger NONE", GetSpellInfo()->Id, caster->GetName());
            return;
        }

        SpellInfo const* spellInfo = GetSpellInfo();
        SpellEffectInfo const& dummy = spellInfo->GetEffect(EFFECT_1);
        TC_LOG_INFO("scripts", "[t05] spell {} by {} picked trigger {}: distance {:.1f}, caster at {:.2f} {:.2f} {:.2f}, trigger at {:.2f} {:.2f} {:.2f}, "
            "alive {}, line of sight: all {} / map only {} / objects only {}, can see {}, check target result {}, immune to the dummy {}",
            spellInfo->Id, caster->GetName(), unit->GetGUID().ToString(), caster->GetDistance(unit),
            caster->GetPositionX(), caster->GetPositionY(), caster->GetPositionZ(), unit->GetPositionX(), unit->GetPositionY(), unit->GetPositionZ(),
            unit->IsAlive() ? "yes" : "no",
            unit->IsWithinLOSInMap(caster, LINEOFSIGHT_ALL_CHECKS, VMAP::ModelIgnoreFlags::M2) ? "yes" : "no",
            unit->IsWithinLOSInMap(caster, LINEOFSIGHT_CHECK_VMAP, VMAP::ModelIgnoreFlags::M2) ? "yes" : "no",
            unit->IsWithinLOSInMap(caster, LINEOFSIGHT_CHECK_GOBJECT, VMAP::ModelIgnoreFlags::M2) ? "yes" : "no",
            caster->CanSeeOrDetect(unit) ? "yes" : "no", uint32(spellInfo->CheckTarget(caster, unit, false)),
            unit->IsImmunedToSpellEffect(spellInfo, dummy, caster) ? "yes" : "no");
    }

    void LogBeforeHit(SpellMissInfo missInfo)
    {
        Unit* target = GetHitUnit();
        TC_LOG_INFO("scripts", "[t05] spell {} reaches {} (miss info {})", GetSpellInfo()->Id,
            target ? target->GetGUID().ToString() : std::string("NONE"), uint32(missInfo));
    }

    void LogHit(SpellEffIndex /*effIndex*/)
    {
        Creature* trigger = GetHitCreature();
        TC_LOG_INFO("scripts", "[t05] spell {} hit trigger {} (AI {}, immune to players {})", GetSpellInfo()->Id,
            trigger ? trigger->GetGUID().ToString() : std::string("NONE"), trigger ? trigger->GetAIName() : std::string(),
            trigger && trigger->IsImmuneToPC() ? "yes" : "no");
    }

    void Register() override
    {
        OnObjectTargetSelect += SpellObjectTargetSelectFn(classic_spell_t05_brazier_summon::LogTarget, EFFECT_1, TARGET_UNIT_NEARBY_ENTRY);
        BeforeHit += BeforeSpellHitFn(classic_spell_t05_brazier_summon::LogBeforeHit);
        OnEffectHitTarget += SpellEffectFn(classic_spell_t05_brazier_summon::LogHit, EFFECT_1, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_classic_boss_mor_grayhoof()
{
    RegisterCreatureAI(classic_boss_mor_grayhoof);
    RegisterSpellScript(classic_spell_t05_brazier_summon);
}
