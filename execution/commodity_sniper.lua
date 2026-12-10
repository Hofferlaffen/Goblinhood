local addon_name, _namespace = ...

local function Bid(itemID, unitPriceMax, quantity)
    local _bid = _namespace.utils.frame.Frame("Frame")
    print("    Created Bid frame", _bid)
    _bid.itemID = itemID
    _bid.unitPriceMax = unitPriceMax
    _bid.totalPriceMax = unitPriceMax * quantity
    _bid.quantity = quantity
    _bid.is_ready = true

    function _bid:send(event_literal, ...)
        print("Sending", event_literal, ...)
        if self.is_ready then
            self.is_ready = false
            self:RegisterEventFunction("COMMODITY_PRICE_UPDATED", self.verify)
            C_AuctionHouse.StartCommoditiesPurchase(self.itemID, self.quantity)
            self.is_pending = true
            end
        end

    function _bid:verify(event_literal, unitPrice, totalPrice)
        print("VERIFY:", self, event_literal, unitPrice, totalPrice)
        if (totalPrice <= self.totalPriceMax) and (unitPrice <= self.unitPriceMax) then
            self.is_verified = true
            self.cached_purchase = totalPrice
            end
        end

    function _bid:log_purchase(event_literal, ...)
        print("Logging purchase", event_literal, ...)
        if self.cached_purchase then
            self.totalPriceMax = self.totalPriceMax - self.cached_purchase
            self.cached_purchase = 0
            if self.totalPriceMax <= 0 then
                self.active = false
                end
            end
        end

    function _bid:confirm(event_literal, ...)
        print("PURCHASE", event_literal, ...)
        if self.is_pending and self.is_verified then
            print("  true")
            --C_AuctionHouse.ConfirmCommoditiesPurchase(self.itemID, self.quantity)
        else
            print("  false")
            end
        self = nil
        end

    _bid:RegisterEventFunction("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", _bid.send)
    _bid:RegisterEventFunction("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", _bid.confirm)
    _bid:RegisterEventFunction("COMMODITY_PURCHASE_SUCCEEDED", _bid.log_purchase)
    return _bid
    end


local function Sniper(itemID, unitPriceMax, totalPriceMax)
    local _f = _namespace.utils.frame.Frame("Frame")
    _f.itemID = itemID
    _f.unitPriceMax = unitPriceMax
    _f.totalPriceMax = totalPriceMax
    _f.scanner = scanner

    function _f:topOfBook(event_literal, itemID)
        if itemID==self.itemID then
            if self.bid then
                if not self.bid.is_ready then
                    return
                    end
                end
            local _ask = C_AuctionHouse.GetCommoditySearchResultInfo(self.itemID, 1)
            if _ask.unitPrice < self.unitPriceMax then
                self:makeBid(_ask.unitPrice, _ask.quantity, _ask.numOwnerItems)
                end
            end
        end

    function _f:makeBid(unitPrice, ask_quantity, numOwnerItems)
        print("  Making Bid Frame for", _f)
        local _q_available = ask_quantity - numOwnerItems
        local _q_affordable = math.floor(self.totalPriceMax/unitPrice)
        local _quantity = min(_q_available, _q_affordable)
        self.bid = Bid(self.itemID, self.unitPriceMax, _quantity)
        print("PROC itemID", self.itemID)
        print(" ", "q_total:", ask_quantity)
        print(" ", "q_auctions:", numOwnerItems)
        print(" ", "q_available:", _q_available)
        print(" ", "q_affordable:", _q_affordable)
        print("", "q =", _quantity)
        end


    _f:RegisterEventFunction("COMMODITY_SEARCH_RESULTS_UPDATED", _f.topOfBook)
    return _f
    end

function TestBuy(itemID, unitPriceMax)
    local _f = _namespace.utils.frame.Frame("Frame")
    _f.itemID = itemID
    _f.unitPriceMax = unitPriceMax
    _f.active = true
    _f.varargs = {1}

    function _f:start(quantity)
        if self.active then
            C_AuctionHouse.StartCommoditiesPurchase(self.itemID, quantity)
            self.active = false
            self.next_step = self.confirm
            self.varargs = {quantity}
            end
        end

    function _f:confirm(quantity)
        C_AuctionHouse.ConfirmCommoditiesPurchase(self.itemID, quantity)
        self.next_step = self.start
        self.active = true
        self.varargs = {1}
        end

    function _f:Run(event_literal)
        if self.varargs then
            self.next_step(self, unpack(self.varargs))
        else
            self.next_step(self)
            end
        end

    _f.next_step = _f.start
    _f:RegisterEventFunction("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", _f.Run)
    return _f
    end



local _com_sniper = {}
_com_sniper.Bid = Bid
_com_sniper.Sniper = Sniper
_com_sniper.Test = TestBuy
_namespace.execution = _com_sniper

--/run snip = gbh.execution.Sniper(769, 75, 1000)
--/run test = TestBuy(769, 75)
--[[
utils/listening/_init_.lua
utils/listening/loot.lua
utils/listening/auction_house.lua
utils/listening/item_text.lua
utils/listening/item.lua
utils/listening/container.lua
utils/listening/tooltip_info.lua
utils/listening/UI_frame_manager.lua
]]



