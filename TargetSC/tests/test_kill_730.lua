-- Test7.30: with the default look (no pin), the SC kill's upright seam glyph
-- (`kill seam style glyph`) stays through the kill, fades on the white ghost
-- halves' curve and grows (ease-out) to x kill_seam_grow by kill_time.
-- `kill seam follow off` restores the Test7.20 flash. Preview path (`preview
-- kill sc`), simulated, not FFXI.
package.path='./TargetSC/?.lua;'..package.path
local R=require('resonance');local P=require('resonance_preview');local M=require('resonance_motion')
local C=require('resonance_controls')
local function copy(t)local r={}for k,v in pairs(t)do r[k]=v end return r end
local function near(a,b,e)return math.abs(a-b)<=(e or 1e-6)end
-- Test8.2: the default look now carries A's seam values; pin the Test7.30
-- ones here so these checks keep testing the same behavior.
local d=copy(R.defaults)
d.kill_seam_follow,d.kill_seam_grow,d.kill_seam_opacity=true,1.5,1
d.kill_seam_curve,d.kill_seam_time=2,-1
assert(M.base.kill_seam_follow==false,'classic keeps the flash')
assert(d.kill_seam_style=='glyph' and d.kill_time==3.1,'cioara look: one seam glyph, 3.1 s kill')

local o=copy(d);R.apply_colors(o)
o.kill_sc_flicker=0 -- steady alpha for the checks (flicker is the halves' own)
local kstart=2+1e-6+o.kill_sc_freeze
local function frame(x,t)
    R.native_level=16
    local p=P.new(assert(P.parse({'kill','sc'},R)),111,0,R,x)
    p:advance(t)
    local f=p.model:frame(111,t,2,4,x)
    local g={}for _,v in ipairs(f.glyphs3 or {})do if v.role=='kill-seam'then g[#g+1]=v end end
    return g,f
end
local function alpha(c)return math.floor(c/16777216)end
local K=o.kill_time
local g0=frame(o,kstart+.05)
assert(#g0==1,'seam glyph at the kill')
local g1=frame(o,kstart+.5)
assert(#g1==1,'still there after the old seam time ('..o.kill_sc_seam..' s)')
assert(g1[1].radius>g0[1].radius,'grows')
assert(alpha(g1[1].color)>=alpha(g0[1].color)-1,'full strength before the ghost fade starts (K*.3)')
local g2=frame(o,kstart+K*.8)
assert(#g2==1 and alpha(g2[1].color)<alpha(g1[1].color),'fading with the halves')
assert(g2[1].radius>g1[1].radius,'still growing')
-- fades on the halves' curve: the glyph and a ghost half ring lose the same share
local function first_ring(t)local _,f=frame(o,t)for _,v in ipairs(f)do if v.role~='mb'then return alpha(v.color)end end end
local r1,r2=first_ring(kstart+.5),first_ring(kstart+K*.8)
local sm=function(v)v=math.max(0,math.min(1,v))return v*v*(3-2*v)end
local expect=1-sm((K*.8-K*.3)/(K*.7))
assert(near(alpha(g2[1].color),255*expect*o.kill_seam_opacity,2),'glyph alpha = ghost curve')
assert(r1 and r1>0 and near(r2/r1,expect,.03),'halves on the same curve ('..tostring(r1)..','..tostring(r2)..')')
assert(#frame(o,kstart+K+.05)==0,'gone at kill_time')
-- size at the end of the kill approaches x grow
local gend=frame(o,kstart+K-.01)
local base_r=g0[1].radius/(1+(o.kill_seam_grow-1)*(1-(1-.05/K)^2))
assert(#gend<=1)
if #gend==1 then assert(near(gend[1].radius,base_r*o.kill_seam_grow,.02*base_r),'reaches x grow') end
-- opacity scales
local half=copy(o);half.kill_seam_opacity=.5
assert(near(alpha(frame(half,kstart+.5)[1].color),alpha(g1[1].color)*.5,2),'opacity scales')
-- follow off = old flash
local old=copy(o);old.kill_seam_follow=false
assert(#frame(old,kstart+.05)==1 and #frame(old,kstart+o.kill_sc_seam+.05)==0,'follow off flashes out')

-- Commands.
local settings=copy(d);local said
local cmd=C.new(settings,d,function()end,function(m)said=m end,R.killala,R.cioara)
cmd('kill',{'seam','follow','off'});assert(settings.kill_seam_follow==false)
cmd('kill',{'seam','follow','on'});assert(settings.kill_seam_follow==true)
cmd('kill',{'seam','grow','2'});assert(settings.kill_seam_grow==2)
cmd('kill',{'seam','opacity','.7'});assert(settings.kill_seam_opacity==.7)
cmd('kill',{'seam','grow','9'});assert(settings.kill_seam_grow==2,'range')
assert(not said:find('[\128-\255]'),'ASCII')
print('test_kill_730 OK')
