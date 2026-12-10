local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("GET_ITEM_INFO_RECEIVED", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_CONVERSION_DATA_READY", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_COUNT_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("ITEM_DATA_LOAD_RESULT", _listener.EventProc)
