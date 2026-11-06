local addon_name, _namespace = ...
print(addon_name, "locked and loaded!")

utils = _namespace.utils

function Goblinhood_OnCompartmentClick()
 print("GOBLINHOOD NÆVNT I MEDIERNE!!!")
 end

function EventProc(self, lit, ...)
 print("Proc", lit, "on", date(), "with varargs:", ...)
 end




