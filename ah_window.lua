local addon_name, _namespace = ...

local function ButtonTwin(owner, text)
    local _Btn = _namespace.utils.frame.Frame("Button", nil, owner, "UIPanelButtonTemplate")
    _Btn.owner = owner
    _Btn:SetText(text)
    _Btn.twin = nil

    function _Btn:Activate(button, is_down)
        self:SetEnabled(false)
        self.is_active = true
        if self.twin then
            self.twin:Deactivate()
            end
        if self.activate_func and self.activate_varargs then
            self.activate_func(unpack(self.activate_varargs))
            end
        end

    function _Btn:Deactivate()
        self:SetEnabled(true)
        self.is_active = false
        end

    function _Btn:HookTwin(twin)
        self.twin = twin
        end

    function _Btn:SetActivateFunc(func, ...)
        self.activate_func = func
        self.activate_varargs = {...}
        end

    _Btn:RegisterForClicks("LeftButtonDown")
    _Btn:SetScript("OnClick", _Btn.Activate)

    return _Btn
    end

local function TwinToggleButtons(owner, text1, text2, size)
    local _btn1 = ButtonTwin(owner, text1)
    local _btn2 = ButtonTwin(owner, text2)
    _btn1:SetSize(unpack(size))
    _btn2:SetSize(unpack(size))
    _btn1:HookTwin(_btn2)
    _btn2:HookTwin(_btn1)
    _btn1:SetPoint("RIGHT", _btn2, "LEFT", 1, 0)
    _btn2:SetEnabled(false)

    return _btn1, _btn2
    end

function AHQueue()
    local queue = utils.Frame("Frame")
    queue.functions = {}
    queue.varargs = {}

    function queue:GetSize()
        return #self.functions
        end

    function queue:IsActive()
        return self:GetSize() > 0
        end

    function queue:Add(func, ...)
        table.insert(self.functions, func)
        table.insert(self.varargs, {...})
        self.is_active = true
        end

    function queue:SetMessageReceived()
        if self.message_in_transit then
            end
        self.message_in_transit = false
        end

    function queue:RunNext()
        if self.is_processing or self.message_in_transit then
            return
            end
        self.is_processing = true
        func = table.remove(self.functions, 1)
        varargs = table.remove(self.varargs, 1)
        if not self:IsActive() then
            self.is_active = false
            end
        self.message_in_transit = true
        func(unpack(varargs))
        self.is_processing = false
        end

    return queue
    end

function AHListener(owner, frequency)
    local _listener = utils.Frame("Frame", nil, owner)
    _listener.owner = owner
    _listener.wait_time = 1 / frequency
    _listener.is_waiting = false
    _listener.is_system_ready = false
    _listener.is_ready = true
    _listener.is_active = true
    _listener._queue = AHQueue()

    function _listener:SetWaiting(...)
        self.is_waiting = true
        self.is_system_ready = false
        end

    function _listener:SetNotWaiting(...)
        self.is_waiting = false
        self._queue:SetMessageReceived()
        end

    function _listener:SetSystemReady(...)
        self.is_system_ready = true
        end

    function _listener:SetMessageQueued()
        end

    function _listener:UpdateStatus()
        local _r1 = self.is_ready
        self.is_ready = self.is_system_ready and (not self.is_waiting) and self.is_active
        if _r1 ~= self.is_ready then
            end
        if self._queue.is_active and self.is_ready then
            self._queue:RunNext()
            end
        end

    function _listener:SetActive()
        self.is_active = true
        end

    function _listener:SetInactive()
        self.is_active = false
        end

    function _listener:Queue(func, ...)
        self._queue:Add(func, ...)
        end

    _listener:RegisterEventFunction(utils.events.AH.ahOpened, _listener.SetActive)
    _listener:RegisterEventFunction(utils.events.AH.ahClosed, _listener.SetInactive)
    _listener:RegisterEventFunction(utils.events.AH.throttleReady, _listener.SetSystemReady)
    _listener:RegisterEventFunction(utils.events.AH.msgSent, _listener.SetWaiting)
    _listener:RegisterEventFunction(utils.events.AH.msgQueued, _listener.SetMessageQueued)
    _listener:RegisterEventFunction(utils.events.AH.responseReceived, _listener.SetNotWaiting)
    _listener:HookScript("OnUpdate", _listener.UpdateStatus)

    return _listener
    end


local function EditBoxCurrency(owner)
    local _Box = utils.Frame("EditBox", nil, owner, "InputBoxTemplate")
    _Box.owner = owner
    _Box:SetAutoFocus(false)
    _Box:SetNumeric(true)
    _Box.factor = nil
    _Box.price = 0

    function _Box:UpdatePrice(userInput, ...)
        if userInput then
            self.price = self:GetNumber() * self.factor
            self.owner:UpdatePrice()
            end
        end

    _Box:HookScript("OnUpdate", _Box.UpdatePrice)

    return _Box
    end

local function EditBoxCopper(owner)
    local _Box = EditBoxCurrency(owner)
    _Box:SetSize(21, 14)
    _Box:SetMaxLetters(2)
    _Box.factor = 1

    return _Box
    end

local function EditBoxSilver(owner)
    local _Box = EditBoxCurrency(owner)
    _Box:SetSize(21, 14)
    _Box:SetMaxLetters(2)
    _Box.factor = 100

    return _Box
    end

local function EditBoxGold(owner)
    local _Box = EditBoxCurrency(owner)
    _Box:SetSize(41, 14)
    _Box:SetMaxLetters(4)
    _Box.factor = 10000

    return _Box
    end


local function PriceInput(owner, prompt, value_log)
    local _f = utils.Frame("Frame", nil, owner)
    _f.owner = owner
    _f:SetWidth(owner:GetWidth()-10)
    _f:SetHeight(15)
    _f.log = value_log or {}

    _f.prompt = _f:CreateFontString(nil, "OVERLAY", "GameTooltipText")
    _f.prompt:SetPoint("LEFT", _f, "LEFT")
    _f.prompt:SetFontHeight(12)
    _f.prompt:SetText(prompt)

    _f.CopperIcon = _f:CreateFontString(nil, "OVERLAY", "GameTooltipText")
    _f.CopperIcon:SetPoint("RIGHT", _f, "RIGHT", 0, 0)
    _f.CopperIcon:SetText("|TInterface\\MoneyFrame\\UI-CopperIcon:15:15:0:0|t")
    _f.Copper = EditBoxCopper(_f)
    _f.Copper:SetPoint("RIGHT", _f.CopperIcon, "LEFT", -1, 0)

    _f.SilverIcon = _f:CreateFontString(nil, "OVERLAY", "GameTooltipText")
    _f.SilverIcon:SetPoint("RIGHT", _f.Copper, "LEFT", -6, 0)
    _f.SilverIcon:SetText("|TInterface\\MoneyFrame\\UI-SilverIcon:15:15:0:0|t")
    _f.Silver = EditBoxSilver(_f)
    _f.Silver:SetPoint("RIGHT", _f.SilverIcon, "LEFT", -1, 0)

    _f.GoldIcon = _f:CreateFontString(nil, "OVERLAY", "GameTooltipText")
    _f.GoldIcon:SetPoint("RIGHT", _f.Silver, "LEFT", -6, 0)
    _f.GoldIcon:SetText("|TInterface\\MoneyFrame\\UI-GoldIcon:15:15:0:0|t")
    _f.Gold = EditBoxGold(_f)
    _f.Gold:SetPoint("RIGHT", _f.GoldIcon, "LEFT", -1, 0)

    function _f:SetItemID(itemID)
        self.itemID = itemID
        self:SetPrice(itemID)
        end

    function _f:UpdatePrice()
        self.price = self.Copper.price + self.Silver.price + self.Gold.price
        if self.itemID then
            self:LogEntries()
            end
        end

    function _f:LogEntries()
        if not self.log[self.itemID] then
            self.log[self.itemID] = {}
            end
        self.log[self.itemID].copper = self.Copper:GetNumber()
        self.log[self.itemID].silver = self.Silver:GetNumber()
        self.log[self.itemID].gold = self.Gold:GetNumber()
        end

    function _f:SetPrice(itemID)
        if self.log[itemID] then
            self.Copper:SetNumber(self.log[itemID].copper)
            self.Silver:SetNumber(self.log[itemID].silver)
            self.Gold:SetNumber(self.log[itemID].gold)
        else
            self.Copper:SetNumber(0)
            self.Silver:SetNumber(0)
            self.Gold:SetNumber(0)
            end
        end

    return _f
    end

local function BuyButton(owner)
    local _Btn = utils.Frame("Button", nil, owner, "UIPanelButtonTemplate")
    _Btn.owner = owner
    _Btn:SetText("Buy")
    _Btn:SetSize(45, 22)

    function _Btn:SetClickFunc(func, ...)
        self.click_func = func
        self.click_func_varargs = {...}
        end

    function _Btn:OnClick(button, isDown)
        if C_AuctionHouse.IsThrottledMessageSystemReady() then
            self.click_func(unpack(self.click_func_varargs))
            end
        end

    _Btn:SetClickFunc(function() end)
    _Btn:RegisterForClicks("LeftButtonDown")
    _Btn:SetScript("OnClick", _Btn.OnClick)

    return _Btn
    end


local function Log()
    local _log = {}
    _log.submitted = {}
    _log.confirmed = {}
    _log.declined = {}
    _log.successful = {}
    _log.failed = {}
    _log.hanging = {}
    _log.purchase = {}

    local function create_metatable()
        local mt_index = {}
        mt_index.frame = utils.Frame("Frame")

        function mt_index:TimestampEntry(bid)
            local res = {}
            res.timeLogged = GetServerTime()
            for k,v in pairs(bid) do
                res[k] = v
                end
            return res
            end

        function mt_index:LogSubmitted(bid)
            table.insert(self.submitted, self:TimestampEntry(bid))
            end

        function mt_index:LogConfirmed(bid)
            table.insert(self.confirmed, self:TimestampEntry(bid))
            end

        function mt_index:LogCanceled(bid)
            table.insert(self.canceled, self:TimestampEntry(bid))
            end

        function mt_index:LogSuccessful(bid)
            table.insert(self.successful, self:TimestampEntry(bid))
            end

        function mt_index:LogFailed(bid)
            table.insert(self.failed, self:TimestampEntry(bid))
            end

        function mt_index:LogHanging(bid)
            table.insert(self.hanging, self:TimestampEntry(bid))
            end

        function mt_index:LogPurchase(bid)
            table.insert(self.purchase, self:TimestampEntry(bid))
            end

        return {["__index"] = mt_index}
        end

    setmetatable(_log, create_metatable())

    return _log
    end

local function Sniper(owner, listener, bid)
    local _sniper = utils.Frame("Frame", "Sniper", owner, "InsetFrameTemplate")
    _sniper.owner = owner
    _sniper.listener = listener
    _sniper.quantity = 0
    _sniper.p_unit = 0
    _sniper.p_total = 0
    _sniper.q_min = 2
    _sniper.q_max = 100
    _sniper.bid = bid
    _sniper.is_running = false
    _sniper.tob_refreshed = {}
    _sniper.tob = {}

    function _sniper:ConfigWindow()
        self:SetWidth(self.owner:GetWidth()-30)

        self.btn_buy = BuyButton(self)
        self.btn_buy:SetPoint("TOPLEFT", self, "TOPLEFT", 6, -5)

        self.input_unit_p_max = PriceInput(self, "Max p_unit:", Goblinhood.logs.sniper_unit_p_max)
        self.input_unit_p_max:SetPoint("TOPLEFT", self.btn_buy, "BOTTOMLEFT", 0, -7)

        self.input_total_p_max = PriceInput(self, "Max p_tot:", Goblinhood.logs.sniper_total_p_max)
        self.input_total_p_max:SetPoint("TOP", self.input_unit_p_max, "BOTTOM", 0, -7)

        self:SetHeight(80)
        end

    function _sniper:ComputeQ(q)
        return max(math.floor(0.65 * q), 1)
        end

    function _sniper:VerifyBid(event_literal, p_unit, p_total)
        --print("Verifying", p_unit, "/", p_total)
        if p_unit < self.input_unit_p_max.price  then
            --self.bid:Confirm()
            self.listener:Queue(self.bid.Confirm, self.bid)
            print("Confirmed @", p_unit)
        else
            --self.bid:Cancel()
            self.listener:Queue(self.bid.Cancel, self.bid)
            print("Canceled @", p_unit)
            end
        end

    function _sniper:GetQ()
        return 5
        end

    function _sniper:SetItemID(itemID)
        self.input_unit_p_max:SetItemID(itemID)
        self.input_total_p_max:SetItemID(itemID)
        self.bid:Ready(self.input_unit_p_max.price, self:GetQ(), itemID)
        self.btn_buy:SetClickFunc(self.bid.Submit, self.bid)
        end

    _sniper:RegisterEventFunction(utils.events.AH.commodityPriceUpdated, _sniper.VerifyBid)

    _sniper:ConfigWindow()
    return _sniper
    end
--[[
/run function test(msg) local _t = date("%S") if _t=="55" then print(msg) return true else return false end end utils.retry(5, test, "HEJ, RØVHULLER")
/run function tprint() print(date("%S")) end utils.recurring(1, tprint)
/run TooltipDataProcessor.AddLinePostCall(Enum.TooltipDataType.Item, function (...) local va = {...} for i=1,#va do if type(va[i])=="table" then utils.inspecttable(va[i]) end end end)
]]

local function Bid(owner, listener, log, print_errors)
    local _bid = {}
    _bid.timeSubmitted = nil
    _bid.p = 0
    _bid.q = 0
    _bid.p_tot = 0
    _bid.itemID = nil

    local function create_metatable(owner, listener, log, print_errors)
        local mt_index = utils.Frame("Frame", nil, owner)
        mt_index.is_active = false
        mt_index.listener = listener
        mt_index.log = log
        mt_index.print_errors = print_errors

        function mt_index:Error(msg)
            if self.print_errors then
                print("<Bid Error>:", msg)
                end
            end

        function mt_index:PerpetualInactivityCheck()
            local function set_inactive()
                t = GetServerTime()
                if self.inactivity_deadline==t then
                    if self.is_active then
                        print("Inactivity deadline reached")
                        self:SetActive(false)
                        end
                    end
                C_Timer.After(.99, set_inactive)
                end
            set_inactive()
            end

        function mt_index:SetInactivityDeadline(t_seconds)
            mt_index.inactivity_deadline = GetServerTime() + t_seconds
            end

        function mt_index:SetActive(bool)
            mt_index.is_active = bool
            end

        function mt_index:SetPending(bool)
            mt_index.is_pending = bool
            end

        function mt_index:SetMIA(bool)
            mt_index.is_mia = bool
            end

        function mt_index:Wipe()
            if self.is_pending then
                self:Error("attempting to wipe pending bid.")
                return
                end
            self.timeSubmitted = nil
            self.p = 0
            self.q = 0
            self.p_tot = 0
            self.itemID = nil
            self:SetActive(false)
            end

        function mt_index:Ready(p, q, itemID)
            if self.is_active then
                self:Error("attempting to overwrite active bid.")
                return
                end
            self.p = p
            self.q = q
            self.p_tot = self.p * self.q
            self.itemID = itemID
            end

        function mt_index:MIATimer(t_seconds)
            local function kill_self()
                if self.is_mia then
                    self:SetPending(false)
                    self:SetActive(false)
                    self:SetMIA(false)
                    end
                end
            C_Timer.After(t_seconds, kill_self)
            end

        function mt_index:Submit()
            if self.is_active then
                self:Error("attempting to resubmit active bid.")
                return
                end
            if self.listener.is_ready then
                --print("Starting purchase of item", self.itemID)
                C_AuctionHouse.StartCommoditiesPurchase(self.itemID, self.q)
                self:SetActive(true)
                self:SetPending(true)
                self:SetMIA(true)
                self.timeSubmitted = GetServerTime()
                self:SetInactivityDeadline(2)
                end
            end

        function mt_index:Confirm()
            if not self.is_active then
                self:Error("attempting to confirm inactive bid.")
                return
                end
            C_AuctionHouse.ConfirmCommoditiesPurchase(self.itemID, self.q)
            --print(" >Confirmed!<")
            end

        function mt_index:Cancel()
            if not self.is_active then
                self:Error("attempting to cancel inactive bid.")
                return
                end
            C_AuctionHouse.CancelCommoditiesPurchase()
            self:SetPending(false)
            self:SetActive(false)
            self:SetMIA(false)
            --print(" >Canceled!<")
            end

        function mt_index:CatchSilentDeath()
            if self.is_active and not self.is_pending then
                --print("Caught silent death.")
                end
            end

        function mt_index:Success()
            --print("Success!")
            self:SetPending(false)
            self:SetActive(false)
            self:SetMIA(false)
            end

        function mt_index:Fail()
            print("FAILURE! FAILURE! FAILURE!")
            local function reset_bid()
                self:SetPending(false)
                self:SetActive(false)
                self:SetMIA(false)
                end
            C_Timer.After(.3, reset_bid)
            end

        return {["__index"]=mt_index}
        end

    setmetatable(_bid, create_metatable(owner, listener))
    _bid:PerpetualInactivityCheck()
    return _bid
    end

local function MonitorButton(owner)
    local _Btn = utils.Frame("Button", nil, owner, "UIPanelButtonTemplate")
    _Btn.owner = owner
    _Btn:SetText("Monitor")
    _Btn:SetSize(45, 22)

    function _Btn:SetClickFunc(func, ...)
        self.click_func = func
        self.click_func_varargs = {...}
        end

    function _Btn:OnClick(button, isDown)
        if C_AuctionHouse.IsThrottledMessageSystemReady() then
            self.click_func(unpack(self.click_func_varargs))
            end
        end

    _Btn:SetClickFunc(function() end)
    _Btn:RegisterForClicks("LeftButtonDown")
    _Btn:SetScript("OnClick", _Btn.OnClick)

    return _Btn
    end

local function Monitorer(owner, listener, data_storage)
    local _monitorer = utils.Frame("Frame", "Monitorer", owner, "InsetFrameTemplate")
    _monitorer.owner = owner
    _monitorer.listener = listener

    function _monitorer:ConfigWindow()
        self:SetWidth(self.owner:GetWidth()-30)

        self.btn_monitor = MonitorButton(self)
        self.btn_monitor:SetPoint("TOPLEFT", self, "TOPLEFT", 6, -5)

        self:SetHeight(80)
        end

    function _monitorer:Monitor()
        end

    function _monitorer:GetCommodityBook(itemID)
        local _books = {}
        local _n = C_AuctionHouse.GetNumCommoditySearchResults(itemID)
        local _book = {}
        local _time = GetServerTime()
        local _cap = 0

        local _min = 0
        local _max = 0
        local _pct5 = 0
        local _pct25 = 0
        local _pct50 = 0
        local _pct75 = 0
        local _pct95 = 0

        for i=1,_n do
            local _entry = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, i)
            local _entry_cleaned = {}
            _entry_cleaned.nSelf = _entry.numOwnerItems
            _entry_cleaned.q = _entry.quantity
            _entry_cleaned.p = _entry.unitPrice
            if i==1 then
                _min = _entry_cleaned.p
                end
            _cap = _cap + (_entry_cleaned.q + _entry_cleaned.p)
            table.insert(_book, _entry_cleaned)
            end
        _books[#_books+1] = {["time"]=_time, ["asks"]=_book}
        self.book = _book
        end

    return _monitorer
    end


local function AHFrame()
    local _frame = utils.Frame("Frame", "GoblinhoodAHWindow", nil, "DefaultPanelTemplate")
    _frame._is_built = false
    _frame.commodity_books = {}
    _frame.commodity_tobs = {}

    function _frame:Config(event_literal)
        if not self._is_built then
            self:ConfigWindow()
            self.listener = AHListener(self, 1000)
            self.log = Log()
            self.bid = Bid(self, self.listener, self.log)

            self.sniper = Sniper(self, self.listener, self.bid)
            self.sniper:SetPoint("TOP", self, "TOP", 0, -50)

            self.listener:SetPoint("BOTTOMLEFT", self.sniper, "TOPLEFT", 0, 3)

            self._is_built = true
            end
        end

    function _frame:ConfigWindow()
        local _parent = AuctionHouseFrame
        self:SetParent(_parent)
        self:SetTitle("Goblinhood")
        self:SetPoint("TOPLEFT", _parent, "TOPRIGHT", -5, -22)
        self:SetPoint("BOTTOMLEFT", _parent, "BOTTOMRIGHT", -5, 75)
        self:SetWidth(300)
        end

    function _frame:SetViewCommodity(event_literal, itemID)
        if itemID then
            self.view = "COMMODITY"
            self.sniper:SetItemID(itemID)
            self.sniper.is_available = true
            self.commodity_id = itemID
            self.item_key = nil
            self.new_auction_id = nil
            end
        end

    function _frame:SetViewItem(event_literal, itemKey, newAuctionID)
        if itemKey then
            self.view = "ITEM"
            self.sniper.is_available = false
            self.commodity_id = nil
            self.item_key = itemKey
            self.new_auction_id = newAuctionID
            end
        end

    function _frame:SetViewBrowse(event_literal)
        self.view = "BROWSE"
        self.sniper.is_available = false
        self.commodity_id = nil
        self.item_key = nil
        self.new_auction_id = nil
        end
    function _frame:GetCommodityBook(event_literal, itemID)
        local _n = C_AuctionHouse.GetNumCommoditySearchResults(itemID)
        local _book = {}
        local _time = _namespace.utils.time.server_time()
        for i=1,_n do
            table.insert(_book, C_AuctionHouse.GetCommoditySearchResultInfo(itemID, i))
            end
        self.commodity_books[_time.unix] = _book
        self.book = _book
        end

    function _frame:GetCommodityTopOfBook(itemID)
        local _time = _namespace.utils.time.server_time()
        local tob = nil
        local n_entries = C_AuctionHouse.GetNumCommoditySearchResults(itemID)
        for i=1,n_entries do
            local _entry = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, i)
            _entry.q_available = _entry.quantity - _entry.numOwnerItems
            if _entry.q_available > 0 then
                tob = _entry
                break
                end
            end
        return tob
        end

    function _frame:UpdateCommodityPQData(commodityPQ)
        end

    function _frame:UpdateCommodityBookData(commodityBook)
        end

    function _frame:UpdateItemPQData(itemPQ)
        end

    function _frame:UpdateItemBookData(itemBook)
        end

    function _frame:BidSuccess()
        self.bid:Success()
        end

    function _frame:BidFail()
        self.bid:Fail()
        end

    function _frame:BidSilentDeath()
        self.bid:CatchSilentDeath()
        end

    _frame:RegisterEventFunction(utils.events.AH.ahOpened, _frame.Config)
    _frame:RegisterEventFunction(utils.events.AH.commodityRefresh, _frame.SetViewCommodity)
    _frame:RegisterEventFunction(utils.events.AH.itemRefresh, _frame.SetViewItem)
    _frame:RegisterEventFunction(utils.events.AH.browseRefresh, _frame.SetViewBrowse)

    _frame:RegisterEventFunction(utils.events.AH.throttleReady, _frame.BidSilentDeath)
    _frame:RegisterEventFunction(utils.events.AH.commodityPurchaseSucceeded, _frame.BidSuccess)
    _frame:RegisterEventFunction(utils.events.AH.commodityPurchaseFailed, _frame.BidFail)
    return _frame
    end

_namespace.AHFrame = AHFrame
