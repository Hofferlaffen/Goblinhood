local addon_name, _namespace = ...

local function indent(idt, ...)
    print(string.rep(" ", max(0, idt)), ...)
    end

local function isiter(obj)
    if(type(obj)=="table") then
        return true else
        return false
        end
    end

local function nesteddir(obj, idt)
    if(type(idt)=="nil") then
        idt = 0
        end
    if(isiter(obj)) then
        for k, v in pairs(obj) do
            indent(idt, k, "-", v)
            if(isiter(v)) then
                nesteddir(v, idt+1)
                end
            end
    else
        indent(idt, obj)
        end
    end

local base = {}
base.indent = indent
base.isiter = isiter
base.nesteddir = nesteddir
_namespace.utils.base = base
