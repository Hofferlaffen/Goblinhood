local addon_name, _namespace = ...

local function CompleteScanner()
    local _scanner = CreateFrame("Frame")
    _scanner.realm = GetRealmName()
    _scanner.time = server_time()
    _scanner.results = {}

    function _scanner:onUpdate(event_literal, itemID)
        if not self.results[itemID] then
            self.results[itemID] = {}
            end
        local _stime = server_time()
        local _asks = {}
        for i=1,C_AuctionHouse.GetNumCommoditySearchResults(itemID) do
            local _entry = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, i)
            local _ask = {["quantity"]=_entry.quantity, ["unitPrice"]=_entry.unitPrice, ["numOwnerItems"]=_entry.numOwnerItems, ["auctionID"]=_entry.auctionID}
            _asks[#_asks+1] = _ask
            end
        self.results[itemID][_stime.unix] = _asks
        end

    _scanner:RegisterEvent("COMMODITY_SEARCH_RESULTS_UPDATED")
    _scanner:SetScript("OnEvent", _scanner.onUpdate)


    return _scanner
    end

local com_ob = {}
com_ob.full_scanner = CompleteScanner
_namespace.scanning.commodity_orderbook = com_ob

