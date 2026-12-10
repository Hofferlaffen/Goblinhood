local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("ITEM_TEXT_BEGIN", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_TEXT_CLOSED", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_TEXT_READY", _listener.EventProc)
