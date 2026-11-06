local addon_name, _namespace = ...

function year()
 return tonumber(date("%Y"))

function month()
 return tonumber(date("%m"))

function year()
 return tonumber(date("%Y"))

function year()
 return tonumber(date("%Y"))

function year()
 return tonumber(date("%Y"))

function year()
 return tonumber(date("%Y"))

function server_time()
 local _stime = GetServerTime()
 local _res = date("*t", _stime)
 _mt = {}
 _mt.unix = _stime
 function _mt:__eq(other)
  print(self.unix, other.unix)
  return self.unix == other.unix
  end
 setmetatable(_res, _mt)
 return _res
 end
