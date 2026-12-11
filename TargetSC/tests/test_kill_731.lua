-- Test7.31: kill seam glyph curve (ease-out power of the growth) and own life
-- (kill_seam_time, capped at kill_time). Defaults reproduce Test7.30.
-- Preview path (`preview kill sc`), simulated, not FFXI.
package.path='./TargetSC/?.lua;'..package.path
local R=require('resonance');local P=require('resonance_preview')
local C=require('resonance_controls')
local function copy(t)local r={}for k,v in pairs(t)do r[k]=v end return r end
local function near(a,b,e)return math.abs(a-b)<=(e or 1e-6)end
-- Test8.2: the default look now carries A's seam values; pin the Test7.30
-- ones here so these checks keep testing the same behavior.
local d=copy(R.defaults)
d.kill_seam_follow,d.kill_seam_grow,d.kill_seam_opacity=true,1.5,1
d.kill_seam_curve,d.kill_seam_time=2,-1
local o=copy(d);R.apply_colors(o);o.kill_sc_flicker=0
local kstart=2+1e-6+o.kill_sc_freeze
local function seam(x,t)
    R.native_level=16
    local p=P.new(assert(P.parse({'kill','sc'},R)),111,0,R,x)
    p:advance(t)
    local f=p.model:frame(111,t,2,4,x)
    for _,v in ipairs(f.glyphs3 or {})do if v.role=='kill-seam'then return v,f end end
    return nil,f
end
local function alpha(c)return math.floor(c/16777216)end
local K=o.kill_time
-- curve: higher power = bigger early in the kill, same end size
local soft,hard=copy(o),copy(o);hard.kill_seam_curve=6
local s1,h1=seam(soft,kstart+K*.15),seam(hard,kstart+K*.15)
assert(h1.radius>s1.radius,'steeper curve grows faster at first')
local s9,h9=seam(soft,kstart+K*.97),seam(hard,kstart+K*.97)
assert(near(h9.radius,s9.radius,.03*s9.radius),'both near x grow by the end')
-- own time: shorter life fades sooner, gone at T, halves still there
local short=copy(o);short.kill_seam_time=1
local a=seam(short,kstart+.5);local b=seam(o,kstart+.5)
assert(a and b and alpha(a.color)<alpha(b.color),'shorter life fades sooner')
local gone,f=seam(short,kstart+1.05)
assert(gone==nil and #f>0,'glyph gone at its time, ghost halves continue')
local big=seam(short,kstart+.95);local big2=seam(o,kstart+.95)
assert(big.radius>big2.radius,'grows over its own (shorter) life')
-- time longer than the kill is capped at kill_time
local long=copy(o);long.kill_seam_time=5
assert(seam(long,kstart+K+.05)==nil,'capped at kill_time')
-- commands
local settings=copy(d);local said
local cmd=C.new(settings,d,function()end,function(m)said=m end,R.killala,R.cioara)
cmd('kill',{'seam','curve','5'});assert(settings.kill_seam_curve==5)
cmd('kill',{'seam','time','1.2'});assert(settings.kill_seam_time==1.2)
cmd('kill',{'seam','time','-1'});assert(settings.kill_seam_time==-1)
cmd('kill',{'seam','curve','20'});assert(settings.kill_seam_curve==5 and said:find('^Use'))
print('test_kill_731 OK')
