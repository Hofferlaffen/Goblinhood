local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("UNIT_TARGET", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_TARGETABLE_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_START", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_SENT", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_STOP", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_SUCCEEDED", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_INTERRUPTIBLE", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_INTERRUPTED", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_FAILED", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_FAILED_QUIET", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_CHANNEL_UPDATE", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_CHANNEL_STOP", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_SPELLCAST_CHANNEL_START", _listener.EventProc)
_listener:RegisterEventFunction("FORBIDDEN_NAME_PLATE_UNIT_ADDED", _listener.EventProc)
_listener:RegisterEventFunction("FORBIDDEN_NAME_PLATE_UNIT_REMOVED", _listener.EventProc)
_listener:RegisterEventFunction("NAME_PLATE_UNIT_ADDED", _listener.EventProc)
_listener:RegisterEventFunction("NAME_PLATE_UNIT_REMOVED", _listener.EventProc)
_listener:RegisterEventFunction("UNIT_DISTANCE_CHECK_UPDATE", _listener.EventProc)
