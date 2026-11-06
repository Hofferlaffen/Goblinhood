local addon_name, _namespace = ...

_namespace.listener:RegisterEventFunction("AUCTION_HOUSE_CLOSED", EventProc)
_namespace.listener:RegisterEventFunction("AUCTION_HOUSE_SHOW", EventProc)
_namespace.listener:RegisterEventFunction("AUCTION_HOUSE_SHOW", Sound)
_namespace.listener:RegisterEventFunction("AUCTION_HOUSE_PURCHASE_COMPLETED", EventProc)
_namespace.listener:RegisterEventFunction("COMMODITY_PURCHASED", EventProc)
_namespace.listener:RegisterEventFunction("COMMODITY_PURCHASE_SUCCEEDED", EventProc)
_namespace.listener:RegisterEventFunction("ITEM_PURCHASED", EventProc)
