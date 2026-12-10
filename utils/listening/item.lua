local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("ITEM_PUSH", _listener.EventProc)
_listener:RegisterEventFunction("LOOT_OPENED", _listener.EventProc)
_listener:RegisterEventFunction("LOOT_ITEM_AVAILABLE", _listener.EventProc)
_listener:RegisterEventFunction("LOOT_READY", _listener.EventProc)
_listener:RegisterEventFunction("LOOT_SLOT_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("LOOT_SLOT_CLEARED", _listener.EventProc)
