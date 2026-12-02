            Debug(settings, "Commodity BuyNowButton protected; manual confirmation.")
            return
        end
        handlingPopup = true
        local ok, err = pcall(button.Click, button)
        handlingPopup = false
        if ok then
            Debug(settings, "Commodity BuyNowButton click attempted.")
        else
            print(PREFIX .. "Commodity confirmation blocked or failed; check the transaction before retrying.")
            if type(err) == "string" and not IsSecret(err) then Debug(settings, err) end
        end
    end)
end

local hookInstalled = false
local function InstallHook()
    if not hookInstalled and type(StaticPopup_Show) == "function" and type(hooksecurefunc) == "function" then
        hooksecurefunc("StaticPopup_Show", OnPopupShown)
        hookInstalled = true
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("AUCTION_HOUSE_SHOW")
eventFrame:RegisterEvent("AUCTION_HOUSE_CLOSED")
eventFrame:RegisterEvent("COMMODITY_PRICE_UPDATED")
eventFrame:RegisterEvent("COMMODITY_PRICE_UNAVAILABLE")
eventFrame:RegisterEvent("COMMODITY_PURCHASE_FAILED")
eventFrame:RegisterEvent("COMMODITY_PURCHASE_SUCCEEDED")
eventFrame:SetScript("OnEvent", function(self, event, arg1, arg2)
    if event == "ADDON_LOADED" then
        if arg1 == ADDON_NAME then
            EnsureDB()
            initialized = true
        end
        InstallHook()
        if initialized and hookInstalled then self:UnregisterEvent("ADDON_LOADED") end
    elseif event == "PLAYER_LOGIN" then
        local db = EnsureDB()
        initialized = true
        InstallHook()
        if hookInstalled then self:UnregisterEvent("ADDON_LOADED") end
        PrintStatus(db)
        self:UnregisterEvent("PLAYER_LOGIN")
    elseif event == "AUCTION_HOUSE_SHOW" then
        InstallCommodityHook()
        -- Also cover a frame initialized after this event handler.
        if C_Timer and type(C_Timer.After) == "function" then
            C_Timer.After(0, function()
                if IsAuctionHouseOpen() then InstallCommodityHook() end
            end)
        end
    elseif event == "COMMODITY_PRICE_UPDATED" then
        OnCommodityQuote(arg1, arg2)
    elseif event == "AUCTION_HOUSE_CLOSED" or event == "COMMODITY_PRICE_UNAVAILABLE"
        or event == "COMMODITY_PURCHASE_FAILED" or event == "COMMODITY_PURCHASE_SUCCEEDED" then
        commodityPurchase = nil
    end
end)
InstallHook()

SLASH_BOUGIESAUTOACCEPTPOPUP1 = "/baap"
SlashCmdList["BOUGIESAUTOACCEPTPOPUP"] = function(message)
    local db = EnsureDB()
    local input = (message or ""):match("^%s*(.-)%s*$"):lower()
    local cmd, arg = input:match("^(%S+)%s*(.-)$")
    cmd, arg = cmd or "", arg or ""

    if cmd == "on" and arg == "" then
        db.isEnabled = true
        PrintStatus(db)
    elseif cmd == "off" and arg == "" then
        db.isEnabled = false
        commodityPurchase = nil
        PrintStatus(db)
    elseif (cmd == "alt" or cmd == "ctrl" or cmd == "shift" or cmd == "maj") and arg == "" then
        db.safetyKey = cmd == "maj" and "SHIFT" or cmd:upper()
        PrintStatus(db)
    elseif cmd == "none" and arg == "" then
        db.safetyKey = "NONE"
        print(PREFIX .. "|cffff2020WARNING: eligible purchase dialogs can be accepted without a key. This setting is saved between sessions.|r")
        PrintStatus(db)
    elseif cmd == "limit" then
        if arg == "off" then
            db.maxPriceCopper = false
            print(PREFIX .. "|cffff2020WARNING: no transaction price limit.|r")
        elseif arg:match("^%d+$") then
            local gold = tonumber(arg)
            if not IsPositiveInteger(gold) or gold > math.floor(MAX_SAFE_INTEGER / COPPER_PER_GOLD) then
                print(PREFIX .. "Invalid limit. Enter a positive whole number of gold.")
                return
            end
            db.maxPriceCopper = gold * COPPER_PER_GOLD
        else
            print(PREFIX .. "Usage: /baap limit <whole gold> | off")
            return
        end
        PrintStatus(db)
    elseif cmd == "debug" and (arg == "on" or arg == "off") then
        db.debug = arg == "on"
        PrintStatus(db)
    else
        PrintStatus(db)
        print("Commands: /baap on | off | alt | ctrl | shift | maj | none")
        print("/baap limit <whole gold> | off ; /baap debug on | off")
    end
end
