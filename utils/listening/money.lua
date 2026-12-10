local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("ACCOUNT_MONEY", _listener.EventProc)
_listener:RegisterEventFunction("CHAT_MSG_MONEY", _listener.EventProc)
_listener:RegisterEventFunction("PLAYER_MONEY", _listener.EventProc)
