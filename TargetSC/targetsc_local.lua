-- In-process link from the skillchain engine (sc_runtime.lua) to the ring
-- model (TargetSC.lua). Test8.1: events arrive as field lists, called
-- directly; no Windower command dispatch is involved. Author: A.
local M={}
local receiver,source_subscribe,source_unsubscribe
function M.set_receiver(fn) receiver=fn end
function M.set_source(subscribe,unsubscribe)
    source_subscribe=subscribe
    source_unsubscribe=unsubscribe
end
function M.subscribe()
    if not source_subscribe then return false end
    source_subscribe()
    return true
end
function M.unsubscribe()
    if source_unsubscribe then source_unsubscribe() end
end
function M.send(fields)
    if type(fields)~='table' or not receiver then return false end
    receiver(fields)
    return true
end
return M
