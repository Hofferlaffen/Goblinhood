local addon_name, _namespace = ...

local _listener = _namespace.utils.frame.Frame("Frame", "listener")

function _listener:EventProc(event_literal, ...)
    print(date("%H:%M:%S [LUA EVENT LOG]:"), event_literal, "with varargs:", ...)
    end

_namespace.vars.listener = _listener
