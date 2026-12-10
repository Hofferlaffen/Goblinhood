local addon_name, _namespace = ...

local function CommodityAuction(auctionID, unitPrice, quantity)
    --[[
    Function for creating a table resembling an Auction object for a commodity,
    i.e. a single price-entry in the orderbook.
    Args:
        auctionID (number): the 'auctionID' value from C_AuctionHouse.GetCommoditySearchResultInfo
        unitPrice (number): the 'unitPrice' value from C_AuctionHouse.GetCommoditySearchResultInfo
        quantity (number): the 'quantity' value from C_AuctionHouse.GetCommoditySearchResultInfo
    Returns:
        commodityAuction (table):
            auctionID (number)
            unitPrice (number)
            quantity (number)
    ]]
    return {["auctionID"]=auctionID, ["unitPrice"]=unitPrice, ["quantity"]=quantity}
    end

local function PnL(vwapShort, vwapLong, quantity)
    --[[
    Function for calculating PnL for a trade.
    Args:
        vwapShort (number): average sell price in copper.
        vwapLong (number): average buy price in copper.
        quantity (number): traded quantity.
    Returns:
        profit (number)
    ]]
    local _AHCut = _namespace.utils.game_constants.AHCut
    return ((1 - _AHcut) * vwapShort - vwapLong) * quantity
    end

local function CommodityOrderbook(timestamp, auctions, quantity, minPrice, maxPrice)
    --[[
    Function for creating a table resembling an Orderbook object for a commodity.
    Args:
        timestamp (table): table of UTC timestamp values
            hour (number)
            min (number)
            wday (number)
            day (number)
            month (number)
            year (number)
            sec (number)
            yday (number)
            isdst (bool)
            unix (number): timestamp in unix
        auctions (table): table of commodityAuction tables
        quantity (number): total quantity posted
        minPrice (number): lowest ask price
        maxPrice (number): highest ask price
    Returns:
        Orderbook (table): table of orderbook data
            timestamp (table)
            actions (table)
            quantity (number)
            minPrice (number)
            maxPrice (number)
    ]]

local function CommoditySweepStats(orderbook)
    --[[
    Function for calculating
    Args:
        orderbook (table): Table resembling an Orderbook object for a commodity.
            timestamp (table): table of UTC timestamp values
                hour (number)
                min (number)
                wday (number)
                day (number)
                month (number)
                year (number)
                sec (number)
                yday (number)
                isdst (bool)
                unix (number): timestamp in unix
            auctions (table): table of commodityAuction tables
            quantity (number): total quantity posted
            minPrice (number): lowest ask price
            maxPrice (number): highest ask price
    Returns:
    ]]
/run FocusFrame.TargetFrameContainer.Portrait
local function CommodityOrderbookStats(orderbook)
    --[[
    Args:
        orderbook (table): Table resembling an Orderbook object for a commodity.
            timestamp (table): table of UTC timestamp values
                hour (number)
                min (number)
                wday (number)
                day (number)
                month (number)
                year (number)
                sec (number)
                yday (number)
                isdst (bool)
                unix (number): timestamp in unix
            auctions (table): table of commodityAuction tables
            quantity (number): total quantity posted
            minPrice (number): lowest ask price
            maxPrice (number): highest ask price
    Returns:
        stats (table):
            quantity (number): total quantity posted
            p_min (number): lowest ask in the orderbook
            p_max (number): highest ask in the orderbook
            p_pct5 (number): price at the 5th percentile
            p_pct25 (number): price at the 25th percentile
            p_pct50 (number): price at the 50th percentile
            p_pct75 (number): price at the 75th percentile
            p_pct95 (number): price at the 95th percentile
    ]]
    local _q = 0
    local _pcts = {5, 25, 50, 75, 95}
    local _pct_idx = 0
    local _stats = {["quantity"]=orderbook.quantity, ["p_min"]=orderbook.minPrice, ["p_max"]=orderbook.maxPrice}
    for i=1,#orderbook.auctions do
        local _entry = orderbook.auctions[i]
        _q += _entry.quantity
        local _pct = _q / orderbook.quantity
        if _pct>_pcts[_pct_idx]/100 then
            _stats["p_pct".._pcts[_pct_idx]] = _entry.unitPrice
            _pct_idx = _pct_idx + 1
            end
        end
    return _stats
    end

local function CommodityIndex(orderbook, stats, sweep)
    --[[
    Args:
        orderbook (table): Table resembling an Orderbook object for a commodity.
            timestamp (table): table of UTC timestamp values
                hour (number)
                min (number)
                wday (number)
                day (number)
                month (number)
                year (number)
                sec (number)
                yday (number)
                isdst (bool)
                unix (number): timestamp in unix
            auctions (table): table of commodityAuction tables
            quantity (number): total quantity posted
            minPrice (number): lowest ask price
            maxPrice (number): highest ask price
        stats (table):
            quantity (number): total quantity posted
            p_min (number): lowest ask in the orderbook
            p_max (number): highest ask in the orderbook
            p_pct5 (number): price at the 5th percentile
            p_pct25 (number): price at the 25th percentile
            p_pct50 (number): price at the 50th percentile
            p_pct75 (number): price at the 75th percentile
            p_pct95 (number): price at the 95th percentile
        sweep (table):

    Returns:
    ]]
