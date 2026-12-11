--[[
Copyright © 2017, Ivaar
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

* Redistributions of source code must retain the above copyright
  notice, this list of conditions and the following disclaimer.
* Redistributions in binary form must reproduce the above copyright
  notice, this list of conditions and the following disclaimer in the
  documentation and/or other materials provided with the distribution.
* Neither the name of SkillChains nor the
  names of its contributors may be used to endorse or promote products
  derived from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL IVAAR BE LIABLE FOR ANY
DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
]]


-- TargetSC 0.20 (Test8.0): the Skillchains detection engine only. The HUD,
-- learning list, demo and //tsc sc commands were removed; this file reads the
-- action packets, resolves skillchain properties, levels and MB windows, and
-- publishes them to the rings through targetsc_bridge.

require('luau')
require('pack')
require('actions')
local local_bus = require('targetsc_local')
skills = require('skills')

-- Fixed engine options (formerly data/skillchains-settings.xml).
-- aeonic=false: other players' aeonic weapon skills keep their base
-- properties (their weapon can't be seen); your own use your equipped weapon.
local AEONIC_OTHERS = false

message_ids = S{110,185,187,317,802}
skillchain_ids = S{288,289,290,291,292,293,294,295,296,297,298,299,300,301,385,386,387,388,389,390,391,392,393,394,395,396,397,767,768,769,770}
buff_dur = {[163]=40,[164]=30,[470]=60}
info = {}
resonating = {}
buffs = {}


skillchains = {'Light','Darkness','Gravitation','Fragmentation','Distortion','Fusion','Compression','Liquefaction','Induration','Reverberation','Transfixion','Scission','Detonation','Impaction','Radiance','Umbra'}

sc_info = {
    Radiance = {'Fire','Wind','Lightning','Light', lvl=4},
    Umbra = {'Earth','Ice','Water','Dark', lvl=4},
    Light = {'Fire','Wind','Lightning','Light', Light={4,'Light','Radiance'}, lvl=3},
    Darkness = {'Earth','Ice','Water','Dark', Darkness={4,'Darkness','Umbra'}, lvl=3},
    Gravitation = {'Earth','Dark', Distortion={3,'Darkness'}, Fragmentation={2,'Fragmentation'}, lvl=2},
    Fragmentation = {'Wind','Lightning', Fusion={3,'Light'}, Distortion={2,'Distortion'}, lvl=2},
    Distortion = {'Ice','Water', Gravitation={3,'Darkness'}, Fusion={2,'Fusion'}, lvl=2},
    Fusion = {'Fire','Light', Fragmentation={3,'Light'}, Gravitation={2,'Gravitation'}, lvl=2},
    Compression = {'Darkness', Transfixion={1,'Transfixion'}, Detonation={1,'Detonation'}, lvl=1},
    Liquefaction = {'Fire', Impaction={2,'Fusion'}, Scission={1,'Scission'}, lvl=1},
    Induration = {'Ice', Reverberation={2,'Fragmentation'}, Compression={1,'Compression'}, Impaction={1,'Impaction'}, lvl=1},
    Reverberation = {'Water', Induration={1,'Induration'}, Impaction={1,'Impaction'}, lvl=1},
    Transfixion = {'Light', Scission={2,'Distortion'}, Reverberation={1,'Reverberation'}, Compression={1,'Compression'}, lvl=1},
    Scission = {'Earth', Liquefaction={1,'Liquefaction'}, Reverberation={1,'Reverberation'}, Detonation={1,'Detonation'}, lvl=1},
    Detonation = {'Wind', Compression={2,'Gravitation'}, Scission={1,'Scission'}, lvl=1},
    Impaction = {'Lightning', Liquefaction={1,'Liquefaction'}, Detonation={1,'Detonation'}, lvl=1},
}

-- Publishes each chain state to the TargetSC ring model.
local targetsc = require('targetsc_bridge').new(sc_info, res, local_bus.send)

chainbound = {}
chainbound[1] = L{'Compression','Liquefaction','Induration','Reverberation','Scission'}
chainbound[2] = L{'Gravitation','Fragmentation','Distortion'} + chainbound[1]
chainbound[3] = L{'Light','Darkness'} + chainbound[2]

local aeonic_weapon = {
    [20515] = 'Godhands',
    [20594] = 'Aeneas',
    [20695] = 'Sequence',
    [20843] = 'Chango',
    [20890] = 'Anguta',
    [20935] = 'Trishula',
    [20977] = 'Heishi Shorinken',
    [21025] = 'Dojikiri Yasutsuna',
    [21082] = 'Tishtrya',
    [21147] = 'Khatvanga',
    [21485] = 'Fomalhaut',
    [21694] = 'Lionheart',
    [21753] = 'Tri-edge',
    [22117] = 'Fail-Not',
    [22131] = 'Fail-Not',
    [22143] = 'Fomalhaut'
}

local function ensure_player()
    if not windower.ffxi.get_info().logged_in then return false end
    local player = windower.ffxi.get_player()
    if not player then return false end
    info.job, info.player = player.main_job, player.id
    buffs[info.player] = buffs[info.player] or {}
    return true
end

-- Your own aeonic weapon (main or ranged) decides aeonic properties for
-- your weapon skills. Gear data may not yet be populated on load.
function update_weapon()
    local main=info.main_bag and info.main_weapon and
        windower.ffxi.get_items(info.main_bag,info.main_weapon)
    local main_weapon=main and main.id or 0
    if main_weapon ~= 0 then
        local ranged=info.range_bag and info.range and
            windower.ffxi.get_items(info.range_bag,info.range)
        info.aeonic=aeonic_weapon[main_weapon] or
            (ranged and aeonic_weapon[ranged.id])
        return
    end
    if not check_weapon or coroutine.status(check_weapon) ~= 'suspended' then
        check_weapon = coroutine.schedule(update_weapon, 10)
    end
end

function aeonic_prop(ability, actor)
    if ability.aeonic and (ability.weapon == info.aeonic and actor == info.player or AEONIC_OTHERS and info.player ~= actor) then
        return {ability.skillchain[1], ability.skillchain[2], ability.aeonic}
    end
    return ability.skillchain
end

function check_props(old, new)
    for k = 1, #old do
        local first = old[k]
        local combo = sc_info[first]
        for i = 1, #new do
            local second = new[i]
            local result = combo[second]
            if result then
                return unpack(result)
            end
            if #old > 3 and combo.lvl == sc_info[second].lvl then
                break
            end
        end
    end
end

-- Expire finished chains (kept while their MB window is still open).
local next_expiry = 0
windower.register_event('prerender', function()
    local now=os.clock()
    if now < next_expiry then return end
    next_expiry=now+(1/30)
    for id,state in pairs(resonating) do
        if math.max(state.times,state.mb_window or 0) + 1 < now then
            targetsc:expire(id)
            resonating[id]=nil
        end
    end
    ensure_player()
end)

function check_buff(t, i)
    if t[i] == true or t[i] - os.time() > 0 then
        return true
    end
    t[i] = nil
end

function chain_buff(t)
    local i = t[164] and 164 or t[470] and 470
    if i and check_buff(t, i) then
        t[i] = nil
        return true
    end
    return t[163] and check_buff(t, 163)
end

categories = S{
    'weaponskill_finish',
    'spell_finish',
    'job_ability',
    'mob_tp_finish',
    'avatar_tp_finish',
    'job_ability_unblinkable',
}

function apply_properties(target, resource, action_id, properties, delay, step, closed, bound, result_level)
    local clock = os.clock()
    local previous=resonating[target]
    local from_fraction=previous and math.max(0,math.min(1,
        (previous.times-math.max(clock,previous.delay))/
        math.max(.1,previous.times-previous.delay))) or .4
    resonating[target] = {
        created=clock,from_fraction=from_fraction,
        from_active=previous and previous.active or nil,
        res=resource,
        id=action_id,
        active=properties,
        delay=clock+delay,
        times=clock+delay+8-step,
        -- Burst is possible only after a real chain result, not after its opener.
        -- Keep this clock independent of the next skillchain step's delay.
        mb_window=step>1 and clock+10 or 0,
        step=step,
        closed=closed,
        bound=bound,
        result_level=result_level, -- Publish the already resolved aeonic tier.
    }
    targetsc:state(target,resonating[target])
end

-- Quiet by default. Trace individual actor/target decisions on demand when
-- another client or addon observes an opener that TargetSC does not show.
local trace_actions=false
local function trace_action(category,actor,target,record,status)
    if not trace_actions then return end
    local name=record and record.ability and record.ability.en or
        (record and tostring(record.resource)..'/'..tostring(record.action_id)) or '-'
    message(('Trace %s actor=%s target=%s action=%s msg=%s result=%s'):format(
        tostring(category),tostring(actor),tostring(target),tostring(name),
        tostring(record and record.message_id or '-'),tostring(status)))
end

function action_handler(act)
    -- MB events already enumerate every affected target; keep that observer
    -- independent of the SC/opener state.
    targetsc:bursts(act)
    targetsc:observe(act) -- 0.18 kill animations: remember each target's last hit
    local packet=ActionPacket.new(act)
    local category=packet:get_category_string()
    if not categories:contains(category) or act.param == 0 then return end

    local actor=packet:get_id()
    local buff_evaluated=false
    local buff_applies=false
    local function buff_for_this_packet()
        -- Chain Affinity and similar buffs are consumed once PER ACTION,
        -- not once per AoE target. All successful targets share the result.
        if not buff_evaluated then
            buff_evaluated=true
            buff_applies=buffs[actor] and chain_buff(buffs[actor]) or false
        end
        return buff_applies
    end

    -- A single action packet can contain many targets and several subactions
    -- per target. Skillchain additional effects take priority over opener
    -- reports so an ordinary hit cannot undo a just-formed skillchain.
    for target in packet:get_targets() do
        if target and target.id then
            local chosen
            local priority=0
            for action in target:get_actions() do
                local message_id=action:get_message_id()
                local effect=action:get_add_effect()
                local param,resource,action_id,interruption,conclusion=action:get_spell()
                local ability=skills[resource] and skills[resource][action_id]
                local candidate
                local rank=0
                if effect and conclusion and
                    skillchain_ids:contains(effect.message_id) then
                    local name=type(effect.animation)=='string' and effect.animation:ucfirst()
                    if name and sc_info[name] then
                        candidate={kind='chain',name=name,resource=resource,
                            action_id=action_id,ability=ability,message_id=message_id}
                        rank=3
                    end
                end
                if rank==0 and ability and
                    (message_ids:contains(message_id) or
                    message_id==2 and buff_for_this_packet()) then
                    candidate={kind='opener',resource=resource,action_id=action_id,
                        ability=ability,message_id=message_id}
                    rank=2
                elseif rank==0 and message_id==529 and chainbound[param] then
                    candidate={kind='chainbound',resource=resource,action_id=action_id,
                        param=param,message_id=message_id}
                    rank=2
                end
                if message_id==100 and buff_dur[param] then
                    buffs[actor]=buffs[actor] or {}
                    buffs[actor][param]=buff_dur[param]+os.time()
                end
                if rank>priority then chosen=candidate;priority=rank end
            end
            if chosen then
                if chosen.kind=='chain' then
                    local previous=resonating[target.id]
                    local level=sc_info[chosen.name].lvl
                    local step=(previous and previous.step or 1)+1
                    if level==3 and previous and chosen.ability then
                        level=check_props(previous.active,aeonic_prop(chosen.ability,actor)) or level
                    end
                    apply_properties(target.id,chosen.resource,chosen.action_id,
                        {chosen.name},chosen.ability and chosen.ability.delay or 3,
                        step,step>5 or level==4,nil,level)
                elseif chosen.kind=='opener' then
                    apply_properties(target.id,chosen.resource,chosen.action_id,
                        aeonic_prop(chosen.ability,actor),chosen.ability.delay or 3,1)
                elseif chosen.kind=='chainbound' then
                    apply_properties(target.id,chosen.resource,chosen.action_id,
                        chainbound[chosen.param],2,1,false,chosen.param)
                end
                trace_action(category,actor,target.id,chosen,chosen.kind)
            else
                trace_action(category,actor,target.id,nil,'no qualifying successful action')
            end
        end
    end
end

ActionPacket.open_listener(action_handler)

windower.register_event('incoming chunk', function(id, data)
    -- 0.18 kill animations: 0x029 action message (actor, target, message id).
    if id == 0x29 then targetsc:defeat(data:unpack('I', 5), data:unpack('I', 9), data:unpack('H', 25)) end
    if id == 0x29 and data:unpack('H', 25) == 206 and data:unpack('I', 9) == info.player then
        buffs[info.player][data:unpack('H', 13)] = nil
    elseif id == 0x50 and data:byte(6) == 0 then
        info.main_weapon = data:byte(5)
        info.main_bag = data:byte(7)
        update_weapon()
    elseif id == 0x50 and data:byte(6) == 2 then
        info.range = data:byte(5)
        info.range_bag = data:byte(7)
        update_weapon()
    elseif id == 0x63 and data:byte(5) == 9 then
        local set_buff = {}
        for n=1,32 do
            local buff = data:unpack('H', n*2+7)
            if buff_dur[buff] or buff > 269 and buff < 273 then
                set_buff[buff] = true
            end
        end
        buffs[info.player] = set_buff
    end
end)

message = function(str)
    windower.add_to_chat(207,'TargetSC: '..str)
end

windower.register_event('job change', function(job)
    local short = res.jobs[job] and res.jobs[job].english_short
    if short then info.job = short end
end)

windower.register_event('zone change', function()
    targetsc:reset('zone')
    resonating = {}
end)

windower.register_event('load', function()
    targetsc:announce()
    if ensure_player() then
        local equip = windower.ffxi.get_items('equipment')
        info.main_weapon = equip.main
        info.main_bag = equip.main_bag
        info.range = equip.range
        info.range_bag = equip.range_bag
        update_weapon()
        buffs[info.player] = {}
    end
end)

windower.register_event('login', function()
    ensure_player()
end)

windower.register_event('unload', function()
    targetsc:stop()
    if check_weapon then coroutine.close(check_weapon) end
end)

windower.register_event('logout', function()
    targetsc:reset('logout')
    if check_weapon then coroutine.close(check_weapon) end
    check_weapon = nil
    info = {}
    resonating = {}
    buffs = {}
end)

-- Same-process integration: the combat engine retains one authoritative state.
local_bus.set_source(function() targetsc:subscribe(resonating) end,
    function() targetsc.subscribed=false end)
return {}
