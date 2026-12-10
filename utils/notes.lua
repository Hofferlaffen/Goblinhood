bag_items =
/run print(C_PlayerInfo.GetName(PlayerLocation:CreateFromUnit("player")))
/dump C_AuctionHouse.

C_AuctionHouse.CalculateCommodityDeposit(itemID, duration, quantity)
C_AuctionHouse.CalculateItemDeposit(item, duration, quantity)
C_AuctionHouse.CanCancelAuction(ownedAuctionID)
C_AuctionHouse.CancelAuction(ownedAuctionID)
C_AuctionHouse.CancelCommoditiesPurchase()
C_AuctionHouse.CancelSell()
C_AuctionHouse.CloseAuctionHouse()
C_AuctionHouse.ConfirmCommoditiesPurchase(itemID, quantity)
C_AuctionHouse.ConfirmPostCommodity(item, duration, quantity, unitPrice)
C_AuctionHouse.ConfirmPostItem(item, duration, quantity, optional bid, optional buyout)
C_AuctionHouse.FavoritesAreAvailable()
C_AuctionHouse.GetAuctionInfoByID(auctionID)
C_AuctionHouse.GetAuctionItemSubClasses(classID)
C_AuctionHouse.GetAvailablePostCount(item)
C_AuctionHouse.GetBidInfo(bidIndex)
C_AuctionHouse.GetBidType(bidTypeIndex)
C_AuctionHouse.GetBids()
C_AuctionHouse.GetBrowseResults()
C_AuctionHouse.GetCancelCost(ownedAuctionID)
C_AuctionHouse.GetCommoditySearchResultInfo(itemID, commoditySearchResultIndex)
C_AuctionHouse.GetCommoditySearchResultsQuantity(itemID)
C_AuctionHouse.GetExtraBrowseInfo(itemKey)
C_AuctionHouse.GetFilterGroups()
C_AuctionHouse.GetItemCommodityStatus(item)
C_AuctionHouse.GetItemKeyFromItem(item)
C_AuctionHouse.GetItemKeyInfo(itemKey, optional restrictQualityToFilter)
C_AuctionHouse.GetItemRequiredLevel(itemKey)
C_AuctionHouse.GetItemKeySampleLink(itemKey)
C_AuctionHouse.GetItemSearchResultInfo(itemKey, itemSearchResultIndex)
C_AuctionHouse.GetItemSearchResultsQuantity(itemKey)
C_AuctionHouse.GetMaxBidItemBid()
C_AuctionHouse.GetMaxBidItemBuyout()
C_AuctionHouse.GetMaxCommoditySearchResultPrice(itemID)
C_AuctionHouse.GetMaxItemSearchResultBid(itemKey)
C_AuctionHouse.GetMaxItemSearchResultBuyout(itemKey)
C_AuctionHouse.GetMaxOwnedAuctionBid()
C_AuctionHouse.GetMaxOwnedAuctionBuyout()
C_AuctionHouse.GetNumBidTypes()
C_AuctionHouse.GetNumBids()
C_AuctionHouse.GetNumCommoditySearchResults(itemID)
C_AuctionHouse.GetNumItemSearchResults(itemKey)
C_AuctionHouse.GetNumOwnedAuctionTypes()
C_AuctionHouse.GetNumOwnedAuctions()
C_AuctionHouse.GetNumReplicateItems()
C_AuctionHouse.GetOwnedAuctionInfo(ownedAuctionIndex)
C_AuctionHouse.GetOwnedAuctionType(ownedAuctionTypeIndex)
C_AuctionHouse.GetOwnedAuctions()
C_AuctionHouse.GetQuoteDurationRemaining()
C_AuctionHouse.GetReplicateItemBattlePetInfo(index)
C_AuctionHouse.GetReplicateItemInfo(index)
C_AuctionHouse.GetReplicateItemLink(index)
C_AuctionHouse.GetReplicateItemTimeLeft(index)
C_AuctionHouse.GetTimeLeftBandInfo(timeLeftBand)
C_AuctionHouse.HasFavorites()
C_AuctionHouse.HasFullBidResults()
C_AuctionHouse.HasFullBrowseResults()
C_AuctionHouse.HasFullCommoditySearchResults(itemID)
C_AuctionHouse.HasFullItemSearchResults(itemKey)
C_AuctionHouse.HasFullOwnedAuctionResults()
C_AuctionHouse.HasMaxFavorites()
C_AuctionHouse.HasSearchResults(itemKey)
C_AuctionHouse.IsFavoriteItem(itemKey)
C_AuctionHouse.IsSellItemValid(item, optional displayError)
C_AuctionHouse.IsThrottledMessageSystemReady()
C_AuctionHouse.MakeItemKey(itemID, optional itemLevel, optional itemSuffix, optional battlePetSpeciesID)
C_AuctionHouse.PlaceBid(auctionID, bidAmount)
C_AuctionHouse.PostCommodity(item, duration, quantity, unitPrice)
C_AuctionHouse.PostItem(item, duration, quantity, optional bid, optional buyout)
C_AuctionHouse.QueryBids(sorts, auctionIDs)
C_AuctionHouse.QueryOwnedAuctions(sorts)
C_AuctionHouse.RefreshCommoditySearchResults(itemID)
C_AuctionHouse.RefreshItemSearchResults(itemKey, optional minLevelFilter, optional maxLevelFilter)
C_AuctionHouse.ReplicateItems()
C_AuctionHouse.RequestMoreBrowseResults()
C_AuctionHouse.RequestMoreCommoditySearchResults(itemID)
C_AuctionHouse.RequestMoreItemSearchResults(itemKey)
C_AuctionHouse.RequestOwnedAuctionBidderInfo(auctionID)
C_AuctionHouse.SearchForFavorites(sorts)
C_AuctionHouse.SearchForItemKeys(itemKeys, sorts)
C_AuctionHouse.SendBrowseQuery(query)
C_AuctionHouse.SendSearchQuery(itemKey, sorts, separateOwnerItems, optional minLevelFilter, optional maxLevelFilter)
C_AuctionHouse.SendSellSearchQuery(itemKey, sorts, separateOwnerItems)
C_AuctionHouse.SetFavoriteItem(itemKey, setFavorite)
C_AuctionHouse.ShouldAutoPopulatePrice()
C_AuctionHouse.StartCommoditiesPurchase(itemID, quantity)
C_AuctionHouse.SupportsCopperValues()

AUCTION_CANCELED > auctionID: number
AUCTION_HOUSE_AUCTIONS_EXPIRED > auctionID: number
AUCTION_HOUSE_AUCTION_CREATED > auctionID: number
AUCTION_HOUSE_BROWSE_FAILURE > nil
AUCTION_HOUSE_BROWSE_RESULTS_ADDED > addedBrowseResults: BrowseResultInfo[]
AUCTION_HOUSE_BROWSE_RESULTS_UPDATED > nil
AUCTION_HOUSE_CLOSED > nil
AUCTION_HOUSE_DISABLED > nil
AUCTION_HOUSE_FAVORITES_UPDATED > nil
AUCTION_HOUSE_ITEM_DELIVERY_DELAY_UPDATE > purchasedItemDeliveryDelay: number, cancelledItemDeliveryDelay: number
AUCTION_HOUSE_NEW_BID_RECEIVED > auctionID: number
AUCTION_HOUSE_NEW_RESULTS_RECEIVED > itemKey: ItemKey?
AUCTION_HOUSE_POST_ERROR > nil
AUCTION_HOUSE_POST_WARNING > nil
AUCTION_HOUSE_PURCHASE_COMPLETED > auctionID: number
AUCTION_HOUSE_SCRIPT_DEPRECATED > nil
AUCTION_HOUSE_SHOW > nil
AUCTION_HOUSE_SHOW_COMMODITY_WON_NOTIFICATION > commodityName: string, commodityQuantity: number
AUCTION_HOUSE_SHOW_ERROR > error: AuctionHouseError
AUCTION_HOUSE_SHOW_FORMATTED_NOTIFICATION > notification: AuctionHouseNotification, text: string, auctionID: number?
AUCTION_HOUSE_SHOW_NOTIFICATION > notification: AuctionHouseNotification
AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED > nil
AUCTION_HOUSE_THROTTLED_MESSAGE_QUEUED > nil
AUCTION_HOUSE_THROTTLED_MESSAGE_RESPONSE_RECEIVED > nil
AUCTION_HOUSE_THROTTLED_MESSAGE_SENT > nil
AUCTION_HOUSE_THROTTLED_SYSTEM_READY > nil
AUCTION_MULTISELL_FAILURE > nil
AUCTION_MULTISELL_START > numRepetitions: number
AUCTION_MULTISELL_UPDATE > createdCount: number, totalToCreate: number
BIDS_UPDATED > nil
BID_ADDED > bidID: number
COMMODITY_PRICE_UNAVAILABLE > nil
COMMODITY_PRICE_UPDATED > updatedUnitPrice: number, updatedTotalPrice: number
COMMODITY_PURCHASED > itemID: number, quantity: number
COMMODITY_PURCHASE_FAILED > nil
COMMODITY_PURCHASE_SUCCEEDED > nil
COMMODITY_SEARCH_RESULTS_ADDED > itemID: number
COMMODITY_SEARCH_RESULTS_RECEIVED > nil
COMMODITY_SEARCH_RESULTS_UPDATED > itemID: number
EXTRA_BROWSE_INFO_RECEIVED > itemID: number
ITEM_KEY_ITEM_INFO_RECEIVED > itemID: number
ITEM_PURCHASED > itemID: number
ITEM_SEARCH_RESULTS_ADDED > itemKey: ItemKey
ITEM_SEARCH_RESULTS_UPDATED > itemKey: ItemKey, newAuctionID: number?
OWNED_AUCTIONS_UPDATED > nil
OWNED_AUCTION_BIDDER_INFO_RECEIVED > auctionID: number, bidderName: string
REPLICATE_ITEM_LIST_UPDATE > nil

-- COMMODITIES

C_AuctionHouse.CalculateCommodityDeposit(itemID, duration, quantity)
C_AuctionHouse.CancelCommoditiesPurchase()
C_AuctionHouse.ConfirmCommoditiesPurchase(itemID, quantity)
C_AuctionHouse.ConfirmPostCommodity(item, duration, quantity, unitPrice)
C_AuctionHouse.GetCommoditySearchResultInfo(itemID, commoditySearchResultIndex)
C_AuctionHouse.GetCommoditySearchResultsQuantity(itemID)
C_AuctionHouse.GetItemCommodityStatus(item)
C_AuctionHouse.GetMaxCommoditySearchResultPrice(itemID)
C_AuctionHouse.GetNumCommoditySearchResults(itemID)
C_AuctionHouse.HasFullCommoditySearchResults(itemID)
C_AuctionHouse.PostCommodity(item, duration, quantity, unitPrice)
C_AuctionHouse.RefreshCommoditySearchResults(itemID)
C_AuctionHouse.RequestMoreCommoditySearchResults(itemID)
C_AuctionHouse.StartCommoditiesPurchase(itemID, quantity)


/run local itemKey = C_AuctionHouse.MakeItemKey(769)
 C_AuctionHouse.SendSearchQuery(itemKey, {}, false)


/run function Scan(itemID)
 _resq = C_AuctionHouse.GetCommoditySearchResultsQuantity(itemID)
 _resi = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, 1)
 return _resq, _resi end

/dump C_AuctionHouse.GetBrowseResults()
/dump scan(

C_AuctionHouse.GetBrowseResults()
C_AuctionHouse.SendSearchQuery(itemKey, sorts, separateOwnerItems, optional minLevelFilter, optional maxLevelFilter)
C_AuctionHouse.GetCommoditySearchResultsQuantity(itemID)
C_AuctionHouse.GetCommoditySearchResultInfo(itemID, 1)
C_AuctionHouse.GetMaxCommoditySearchResultPrice(itemID)


/run function buy(id, q)
 C_AuctionHouse.StartCommoditiesPurchase(id, q)
 C_AuctionHouse.ConfirmCommoditiesPurchase(id, q)
 end

/run function


C_Container.CalculateTotalNumberOfFreeBagSlots()
C_Container.ContainerIDToInventoryID(containerID)
C_Container.GetContainerFreeSlots(containerIndex)
C_Container.GetContainerItemID(containerIndex, slotIndex)
C_Container.GetContainerItemInfo(containerIndex, slotIndex)
C_Container.GetContainerItemLink(containerIndex, slotIndex)
C_Container.GetContainerItemPurchaseCurrency(containerIndex, slotIndex, itemIndex, isEquipped)
C_Container.GetContainerItemPurchaseInfo(containerIndex, slotIndex, isEquipped)
C_Container.GetContainerItemPurchaseItem(containerIndex, slotIndex, itemIndex, isEquipped)
C_Container.GetContainerItemQuestInfo(containerIndex, slotIndex)
C_Container.GetContainerNumFreeSlots(bagIndex)
C_Container.GetContainerNumSlots(containerIndex)
C_Container.GetItemCooldown(itemID)
C_Container.HasContainerItem(containerIndex, slotIndex)
C_Container.SplitContainerItem(containerIndex, slotIndex, amount)
C_Container.UseContainerItem(containerIndex, slotIndex, optional unitToken, optional bankType, optional reagentBankOpen)
