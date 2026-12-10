local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("TOOLTIP_SHOW_ITEM_COMPARISON", _listener.EventProc)
