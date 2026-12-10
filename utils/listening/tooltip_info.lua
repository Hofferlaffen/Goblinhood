local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("TOOLTIP_DATA_UPDATE", _listener.EventProc)
