local addon_name, _namespace = ...
print(addon_name, "locked and loaded!")

local function Goblinhood_OnCompartmentClick()
	print("GOBLINHOOD NÆVNT I MEDIERNE!!!")
	end

local vars = {}
_namespace.vars = vars

_namespace.AHWindow = _namespace.AHFrame()



Goblinhood.ns = _namespace
