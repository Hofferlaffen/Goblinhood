local addon_name, _namespace = ...

local function Frame(frame_type, name, parent, inherits)
    local _frame = CreateFrame(frame_type, name, parent, inherits)
    _frame.events = {}

    function _frame:OnEvent(event_literal, ...)
        local _funcs = self.events[event_literal]
        if #_funcs>0 then
            for i=1,#_funcs do
                local _func = _funcs[i]
                local _valid, _result = pcall(_func, self, event_literal, ...)
                if not _valid then
                    print("<FRAME EVENT ERROR>", _result)
                    end
                end
            end
        end

    _frame:SetScript("OnEvent", _frame.OnEvent)

    function _frame:RegisterEventFunction(event_literal, func)
        if not self.events[event_literal] then
            self:RegisterEvent(event_literal)
            self.events[event_literal] = {}
            end
        _len = #self.events[event_literal]
        self.events[event_literal][_len+1] = func
        end

    function UnRegisterEventFunction(event_literal, func)
        if table.contains(self.events, event_literal) then
            if table.contains(self.events[event_literal], func) then

                end
            end
        end

    return _frame
    end

local function MainFrame()
    local _frame = Frame("Frame", "Goblinhood Main Frame", UIParent, "BackdropTemplate")

    function _frame:Config()
        self:LoadVars()
        self:ConfigWindow()
        end

    function _frame:LoadVars()
        if not _G.Goblinhood then
            local _vars = {}
            _vars.orderbooks = {}
            _vars.characters = {}
            _G.Goblinhood = _vars
            end
        self.vars = _G.Goblinhood
        end

    function _frame:ConfigWindow()
        self:SetPoint("CENTER", UIParent, "CENTER")
        self:SetWidth(150)
        self:SetHeight(250)
        self:SetBackdrop(BACKDROP_TUTORIAL_16_16)
        end

    _frame:RegisterEventFunction("PLAYER_LOGIN", _frame.Config)
    return _frame
    end

local _frames = {}
_frames.Frame = Frame
_frames.MainFrame = MainFrame
_namespace.utils.frame = _frames

