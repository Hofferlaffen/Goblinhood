local addon_name, _namespace = ...

_namespace.listener:RegisterEventFunction("ACCOUNT_MONEY", EventProc)
_namespace.listener:RegisterEventFunction("CHAT_MSG_MONEY", EventProc)
_namespace.listener:RegisterEventFunction("PLAYER_MONEY", EventProc)
