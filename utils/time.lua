local addon_name, _namespace = ...

function server_time()
    local _stime = GetServerTime()
    local _res = date("*t", _stime)
    _res.unix = _stime
    return _res
    end

local time = {}
time.server_time = server_time
_namespace.utils.time = time
