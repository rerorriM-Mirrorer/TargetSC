-- Exercise the actual addon command/lifecycle handlers with a simulated native
-- sink and Windower API. This does not load a DLL or render a game frame.
package.path='./TargetSC/?.lua;'..package.path
require('tests.pin_classic') -- Test7.29: Test7.28 defaults
local now=0
local realclock=os.clock os.clock=function()return now end
local events,messages,commands={}, {}, {}
local saved
local native={starts=0,stops=0,clears=0,draws=0,rings={}}
function native.version()return '0.5.0'end
function native.start()native.starts=native.starts+1 return 'running'end
function native.stop()native.stops=native.stops+1 end
function native.clear()native.clears=native.clears+1 native.rings={} native.discs={}end
function native.begin(index,id)native.index=index native.id=id native.rings={} native.discs={}end
function native.ring(r,h,w,c,px,sectors,c2,c3,c4,rotation,gap,blend,fade)
    assert(sectors>=1 and sectors<=4 and rotation==rotation and gap>=0 and gap<=60)
    assert(fade==nil,'0.5.0 native receives no arc fade arguments')
    assert(blend==0,'0.5.0 native receives no ring gradient flag')
    native.rings[#native.rings+1]={r,h,w,c,px,sectors,c2,c3,c4,rotation,gap}
end
function native.disc(r,h,a,c,g,outline,sectors,c2,c3,c4,blend,inner,outer)
    assert(sectors>=1 and sectors<=4 and outline>=0 and outline<=4294967295)
    -- Test3.5: a 0.5.0 DLL never receives the 0.7.0 radial arguments.
    assert(inner==nil and outer==nil,'0.5.0 native receives no radial fill arguments')
    -- Test3: this mock reports DLL 0.5.0, so Lua must send its four-step
    -- gradient fallback (blend 0) rather than the 0.6.0 gradient flag.
    assert(blend==0,'0.5.0 native receives no gradient flag')
    if sectors==4 then native.fallbacks=(native.fallbacks or 0)+1 end
    native.discs=native.discs or {};native.discs[#native.discs+1]={r,h,a,c,g,outline,sectors,c2,c3,c4}
end
function native.commit()native.draws=native.draws+1 end
function native.status()return 'simulated native sink'end
local mob={id=71,index=12,hpp=100,is_npc=true,spawn_type=16,model_size=1.5,model_scale=1,valid_target=true}
local player={status=0}
local identity=71
windower={addon_path='./TargetSC/',
    add_to_chat=function(_,text)messages[#messages+1]=text end,
    send_command=function(text)commands[#commands+1]=text end,
    debug=function()end,dir_exists=function()return true end,
    ffxi={get_info=function()return{logged_in=true}end,get_player=function()return player end,
        get_mob_by_target=function()return mob end,
        get_mob_by_index=function()return {id=identity,valid_target=true}end},
    register_event=function(...)
        local args={...}local fn=table.remove(args)
        for _,name in ipairs(args)do events[name]=fn end
    end}
_addon={}
package.preload.chat=function()string.color=function(s)return s end return {}end
package.preload.config=function()return {load=function(d)return d end,save=function(settings)saved=settings end}end
package.preload._TargetSC=function()return native end
package.preload.sc_runtime=function()return {}end
assert(loadfile('TargetSC/TargetSC.lua'))()
events.load()
assert(native.starts==1 and #commands==0,'standalone package never commands another addon')
local command=events['addon command']
local said={} local _chat=windower.add_to_chat windower.add_to_chat=function(_,m)said[#said+1]=m end
command('sc','status') windower.add_to_chat=_chat
assert(said[1] and said[1]:find('removed',1,true),'//tsc sc explains the HUD was removed (Test8.0)')
command('preview','demo','Liquefaction')
for _,t in ipairs({.5,2.5,3.05,9.5,17.5,24.5,30.5,33.9,40.1})do now=t events.prerender() end
assert(native.draws==9 and #native.rings==0,'preview exits with clean geometry')
command('preview','Fusion','2') now=41 events.prerender()
assert(#native.rings>0)
identity=72 now=41.1 events.prerender() assert(#native.rings==0,'recycled index hidden')
identity=71 now=41.2 events.prerender() assert(#native.rings==0,'preview canceled on tracking failure')
command('preview','Radiance','4') now=41.7 events.prerender() assert(#native.rings>0)
player.status=4 now=41.8 events.prerender() assert(#native.rings==0,'cutscene clears')
player.status=0 command('off') assert(native.stops==1)
command('on') assert(native.starts==2)
command('preset','vivid') command('motion','sine') command('layout','symmetric')
command('flutter','period','.2') command('flutter','amplitude','.3') command('flutter','damping','1')
command('width','2') command('glow','.5') command('brightness','1.5')
command('discs','off') command('discs','on') command('discs','opacity','.25')
command('hum','amplitude','.02') command('hum','period','.2') command('hum','slowdown','2') command('hum','gain','.5')
command('ground','height','.05') command('fade','duration','.9')
command('discs','outline','.6') command('discs','style','outline') command('discs','height','.01')
command('discs','speed','.5') command('discs','slowdown','2')
command('awakening','off') command('awakening','on') command('awakening','opacity','.2')
assert(saved.disc_style=='outline' and saved.hum_amplitude==.02 and saved.disc_speed==.5)
command('discs','speed','nan') command('hum','amplitude','99') command('discs','style','invalid')
assert(saved.disc_speed==.5 and saved.hum_amplitude==.02 and saved.disc_style=='outline','invalid options cannot overwrite settings')
command('ground','height','.39')
command('mb','idle','.1') command('mb','burst','.7') command('mb','period','2')
command('mb','rise','.6') command('mb','expand','.2') command('sky','expand','.5')
assert(saved.mb_idle==.1 and saved.mb_burst==.7 and saved.mb_period==2 and saved.sky_expand==.5)
command('mb','idle','2') command('mb','period','nan') command('sky','expand','99')
assert(saved.mb_idle==.1 and saved.mb_period==2 and saved.sky_expand==.5)
command('preview','burst','Wind') now=now+.1 events.prerender()
assert(#native.discs>0,'new burst preview renders through actual addon handler')
command('preview','off')
command('mb','style','clapper') command('mb','breath','min','.3') command('mb','breath','gain','4')
command('mb','lift','.2') command('mb','return','.9') command('mb','shimmer','1.2')
command('ground','lift','.04')
command('sky','descent','1.5') assert(saved.sky_descent==1.5)
command('sky','descent','-2') assert(saved.sky_descent==-2)
command('sky','descent','nan') command('sky','descent','5') assert(saved.sky_descent==-2)
command('sky','descent','0') assert(saved.sky_descent==0)
assert(saved.mb_style=='clapper'and saved.mb_breath_min==.3 and saved.mb_breath_gain==4 and saved.mb_lift==.2)
assert(saved.mb_return==.9 and saved.mb_shimmer==1.2 and saved.ground_lift==.04)
command('mb','opacity','.6') assert(saved.mb_opacity==.6)
command('mb','overall','.5') command('mb','ending','style','both')
command('mb','intro','.3') command('mb','intro','flashes','1')
assert(saved.mb_intro==.3 and saved.mb_intro_flashes==1)
command('mb','intro','flashes','1.5') command('mb','intro','1')
assert(saved.mb_intro==.3 and saved.mb_intro_flashes==1)
command('discs','minimum','.5') command('sky','hold','.5')
assert(saved.mb_overall==.5 and saved.mb_ending_style=='both'and saved.disc_minimum==.5 and saved.sky_hold==.5)
command('mb','ending','style','invalid') command('mb','overall','2') command('sky','hold','nan')
assert(saved.mb_overall==.5 and saved.mb_ending_style=='both'and saved.sky_hold==.5)
command('mb','opacity','2') assert(saved.mb_opacity==.6)
command('discs','speed','level2','.7') assert(saved.disc_speed_level2==.7 and saved.disc_speed==.5)
command('discs','speed','opener','.25') assert(saved.disc_speed_opener==.25)
command('discs','speed','level2','nan') assert(saved.disc_speed_level2==.7)
command('opener','preset','combined')
assert(saved.opener_gap==12 and saved.opener_glow=='black'and saved.opener_muted)
assert(saved.ground_height==.39 and saved.disc_outline==.6,'opener preset preserves other tuning')
command('opener','preset','original')
assert(saved.opener_gap==0 and saved.opener_glow=='color'and not saved.opener_muted)
command('opener','gap','on') command('opener','glow','off') command('opener','muted','on')
assert(saved.opener_gap==12 and saved.opener_glow=='off'and saved.opener_muted)
command('opener','gap','nan') command('opener','gap','61') command('opener','glow','bad')
command('opener','muted','bad') command('opener','preset','bad')
assert(saved.opener_gap==12 and saved.opener_glow=='off'and saved.opener_muted)
command('opener','gap','off') assert(saved.opener_gap==0)
command('opener','gap','12') assert(saved.opener_gap==12)
command('opener','muted') assert(not saved.opener_muted)
for _,name in ipairs({'gap','black','muted','quiet','combined'})do command('opener','preset',name)end
command('preset','discsoff') assert(saved.discs==false and saved.awakening==true)
command('preset','discson') assert(saved.discs==true)
command('height','2') command('preset','default')
for k,v in pairs(require('resonance').defaults)do assert(saved[k]==v,'resettable snapshot default '..k)end
command('motion','flutter') command('layout','grounded')
command('opacity','.4') command('scale','1.5') command('intensity','0') command('height','1.2')
command('preview','no-such-property')
command('scale','nan') command('scale','100') command('preview','Fusion','2.5')
command() assert(messages[#messages]:find('help'))
command('status')
command('_event','1','session','1','online','41.8')
command('_event','1','session','2','state','41.8','71','1','41.8','44.8','51.8','0','1','1','0','Liquefaction','Fire','1')
command('_event','1','session','3','synced','41.8')
now=42.3 events.prerender() assert(#native.rings>0)
-- Position is resolved by the native sink from the unchanged index, so Lua
-- movement never modifies event deadlines or replays a source state.
mob.x=20 now=42.4 events.prerender() assert(native.id==71)
-- Test5.0: an ordinary death dims over `detarget time` (1 s) with the
-- animation still running, instead of cutting out.
local function brightest()local m=0 for _,r in ipairs(native.rings)do m=math.max(m,math.floor(r[4]/16777216))end return m end
local before=brightest()
mob.hpp=0 now=42.5 events.prerender() assert(#native.rings>0 and native.id==71,'death dims instead of cutting')
now=43.0 events.prerender() assert(#native.rings>0 and brightest()<before*.75,'dimming from the first moment')
now=43.55 events.prerender() assert(#native.rings==0,'gone after detarget time')
mob.hpp=100 mob.id=72 identity=72 now=43.6 events.prerender() assert(#native.rings==0,'new target has no invented state')
mob=nil now=43.7 events.prerender() assert(#native.rings==0,'despawn clears')
events['zone change']() assert(#native.rings==0)
mob={id=71,index=12,hpp=100,is_npc=true,spawn_type=16,model_size=1.5,model_scale=1,valid_target=true}
identity=71;now=100;command('preview','mb')
for _,t in ipairs({0,9,12.6,17,23.8,24,29.8,30,38.8,40.1})do
 now=100+t;events.prerender()
 assert(#native.rings<=32 and #native.discs<=8)
end
assert(#native.rings==0 and #native.discs==0)
command('preview','off')
-- Test3.9: previews may draw on yourself (target self, nothing, or `self`);
-- live resonance still never selects your own character.
do
 local me={id=500,index=300,hpp=100,is_npc=false,in_party=true,model_size=1,model_scale=1,valid_target=true}
 local target=nil
 local get_target,get_index=windower.ffxi.get_mob_by_target,windower.ffxi.get_mob_by_index
 windower.ffxi.get_mob_by_target=function(which)if which=='me'then return me end return target end
 windower.ffxi.get_mob_by_index=function(index)if index==me.index then return {id=me.id,valid_target=true}end return get_index(index)end
 -- Nothing targeted: preview draws on you.
 now=200;command('preview','Fusion','2');now=200.5;events.prerender()
 assert(native.id==500 and native.index==300 and #native.rings>0,'no target: preview on self')
 -- Retargeting an enemy mid-preview does not cancel a self preview.
 target=mob;now=200.6;events.prerender()
 assert(native.id==500 and #native.rings>0,'self preview persists while targeting an enemy')
 command('preview','off')
 -- With an enemy targeted, plain preview uses the enemy; `self` forces you.
 now=201;command('preview','Fusion','2');now=201.3;events.prerender()
 assert(native.id==71,'enemy target: preview on enemy')
 command('preview','off')
 now=202;command('preview','self','Fusion','2');now=202.3;events.prerender()
 assert(native.id==500 and #native.rings>0,'preview self forces you')
 command('preview','off')
 -- Targeting yourself: preview on you; live state never draws on you.
 target=me;now=203;command('preview','Distortion','2');now=203.3;events.prerender()
 assert(native.id==500,'self targeted: preview on self')
 -- Test5.0: `preview off` dims away like an untarget (1 s), then nothing.
 command('preview','off');now=203.5;events.prerender()
 assert(native.id==500 and #native.rings>0,'stopped preview dims away on you')
 now=204.4;events.prerender()
 assert(#native.rings==0 and #native.discs==0,'no live resonance on yourself')
 windower.ffxi.get_mob_by_target,windower.ffxi.get_mob_by_index=get_target,get_index
end
-- Test4.3: frames classic|even|full world update cadence at 60 fps.
do
 local commit=native.commit
 local stamps
 native.commit=function()commit();if stamps then stamps[#stamps+1]=now end end
 local function run(mode,start)
  command('frames',mode)
  now=start;command('preview','Fusion','2')
  stamps={}
  for i=0,119 do now=start+.01+i/60;events.prerender()end
  local got=stamps;stamps=nil;command('preview','off')
  local gaps={}
  for i=2,#got do gaps[math.floor((got[i]-got[i-1])*600+.5)]=true end
  return #got,gaps
 end
 local n_full=run('full',300)
 assert(n_full>=119,'full renders every frame: '..n_full)
 local n_even,even=run('even',310)
 local list={}for k in pairs(even)do list[#list+1]=k end
 table.sort(list)
 assert(#list==1 and list[1]==20 and n_even>=59 and n_even<=61,'even: every other frame, '..n_even..' gaps '..table.concat(list,','))
 local n_classic=run('classic',320)
 assert(n_classic>=39 and n_classic<=61,'classic unchanged ~30 Hz: '..n_classic)
 command('frames','sideways')
 native.commit=commit
end
command('restart') assert(commands[#commands]=='lua reload TargetSC')
local reload_count=0 for _,c in ipairs(commands)do if c=='lua reload TargetSC'then reload_count=reload_count+1 end end
assert(reload_count==1)
events.unload() assert(native.stops>=2)
os.clock=realclock
print('PASS actual addon lifecycle/commands: preview timeline, native submissions, identity gate, cutscene, zone, off/on, settings, help, restart/unload')
