local addon_name, _namespace = ...

local function InitConfig()
	if not Goblinhood.vars then
		Goblinhood.vars = {}
		Goblinhood.vars.AHWindow = {}
		end
    if not Goblinhood.logs then
		Goblinhood.logs = {}
		Goblinhood.logs.sniper_unit_p_max = {}
		Goblinhood.logs.sniper_total_p_max = {}
		end
	end

InitConfig()
