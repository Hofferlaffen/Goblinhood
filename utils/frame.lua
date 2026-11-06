local addon, _namespace = ...

_namespace.utils.Frame = function(frame_type, name, ...)
 local _frame = CreateFrame(frame_type, ...)
 local mt = getmetatable(_frame)
 mt["__index"]["Events"] = {}
 mt["__index"]["name"] = name
 setmetatable(_frame, mt)

 function _frame:OnEvent(event_literal, ...)
  local _funcs = self.Events[event_literal]
  if #_funcs>0 then
   for i=1,#_funcs do
    local _func = _funcs[i]
    local _valid, _result = pcall(_func, self, event_literal, ...)
    if _valid then
     return _result
     else
     print("INVALID")
     end
    end
   end
  end

 _frame:SetScript("OnEvent", _frame.OnEvent)

 function _frame:RegisterEventFunction(event_literal, func)
  if not self.Events[event_literal] then
   self.Events[event_literal] = {}
  _len = #self.Events[event_literal]
  self:RegisterEvent(event_literal)
  self.Events[event_literal][_len+1] = func
   end
  end
 return _frame
 end


