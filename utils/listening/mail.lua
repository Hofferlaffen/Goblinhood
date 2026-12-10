local addon_name, _namespace = ...

local _listener = _namespace.vars.listener

_listener:RegisterEventFunction("CLOSE_INBOX_ITEM", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_CLOSED", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_FAILED", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_INBOX_UPDATE", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_LOCK_SEND_ITEMS", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_SEND_INFO_UPDATE", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_SEND_SUCCESS", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_SHOW", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_SUCCESS", _listener.EventProc)
_listener:RegisterEventFunction("MAIL_UNLOCK_SEND_ITEMS", _listener.EventProc)
_listener:RegisterEventFunction("SEND_MAIL_COD_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("SEND_MAIL_MONEY_CHANGED", _listener.EventProc)
_listener:RegisterEventFunction("UPDATE_PENDING_MAIL", _listener.EventProc)
