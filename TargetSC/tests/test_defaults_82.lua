-- Test8.2: Cioara's look of 2026-12-11 13:16 is the default (M.cioara), and
-- //tsc help is the short player list; //tsc help tuning lists the rest;
-- //tsc reset = preset default. Simulated, not FFXI.
package.path='./TargetSC/?.lua;'..package.path
local M=require('resonance_motion')
local d=M.defaults
assert(d.kill_seam_style=='glyph'and d.kill_seam_follow==true and d.kill_seam_time==.9 and d.kill_seam_curve==8,'seam timing')
assert(d.kill_seam_size==.6 and d.kill_seam_grow==4 and d.kill_seam_opacity==.6,'seam size/grow/opacity')
assert(d.glyph_shimmer_far==.3 and d.glyph_shimmer_gain==.15 and d.kill_time==3.1 and d.ghost==.09,'shimmer, kill, ghost')
assert(d.disc_blend=='firm'and d.dark_look=='void'and d.umbra_ending=='vanish','spot checks')
assert(M.cioara.enabled==nil and M.cioara.debug==nil,'enabled/debug not part of the look')
for k,v in pairs(M.cioara)do if M.base[k]~=nil then assert(d[k]==v,'default follows the snapshot: '..k)end end -- frames lives in TargetSC.lua (full)
-- help text
local src=assert(io.open('TargetSC/TargetSC.lua','rb')):read('*a')
local pub=src:match('local help_public=(%b{})')
local tun=src:match('local help_tuning=(%b{})')
assert(pub and tun,'two help lists')
local n=0 for _ in pub:gmatch("\n    {'")do n=n+1 end
assert(n>=12 and n<=20,'short public help: '..n)
for _,word in ipairs({"'on|off'","'display sc|mb|both|off'","'opacity <0-1>'","'scale <0.25-3>'","'height <0.25-3>'",
    "'kill on|off'","'ghost <0-1>'","'reset'","'status'","'help tuning'"})do
    assert(pub:find(word,1,true),'public help has '..word)
end
assert(not pub:find("'umbra",1,true)and not pub:find("'mb ending",1,true),'no tuning in public help')
assert(tun:find("{'umbra",1,true)and tun:find("{'kill seam",1,true)and tun:find("{'preset",1,true),'tuning list keeps the look commands')
assert(not src:find("'sc <command>'",1,true),'no //tsc sc in help')
assert(src:find("command=='reset'",1,true)and src:find("visual_command('preset',{'default'})",1,true),'reset = preset default')
print('PASS Test8.2 defaults (Cioara 2026-12-11) and help split')
