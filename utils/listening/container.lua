local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("BAG_CLOSED", _listener.EventProc)
_listener:RegisterEventFunction("BAG_CONTAINER_UPDATE", _listener.EventProc)
_listener:RegisterEventFunction("BAG_NEW_ITEMS_UPDATED", _listener.EventProc)
_listener:RegisterEventFunction("BAG_OPEN", _listener.EventProc)
_listener:RegisterEventFunction("BAG_OVERFLOW_WITH_FULL_INVENTORY", _listener.EventProc)
_listener:RegisterEventFunction("BAG_SLOT_FLAGS_UPDATED", _listener.EventProc)
_listener:RegisterEventFunction("BAG_UPDATE", _listener.EventProc)
_listener:RegisterEventFunction("BAG_UPDATE_COOLDOWN", _listener.EventProc)
_listener:RegisterEventFunction("BAG_UPDATE_DELAYED", _listener.EventProc)
_listener:RegisterEventFunction("INVENTORY_SEARCH_UPDATE", _listener.EventProc)
