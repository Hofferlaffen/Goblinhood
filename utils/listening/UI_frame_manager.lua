local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("FRAME_MANAGER_UPDATE_ALL", _listener.EventProc)
_listener:RegisterEventFunction("FRAME_MANAGER_UPDATE_FRAME", _listener.EventProc)
