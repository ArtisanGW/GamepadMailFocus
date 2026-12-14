-- Gamepad Mail Focus: a vanilla addon, uses only the game. Event frame, /gpmf
-- and GamepadMailFocusDB; what it does is in Focus.lua.
local addonName, addon = ...

local function printToChat(message)
    DEFAULT_CHAT_FRAME:AddMessage("|cff66bbffGamepad Mail Focus:|r " .. message)
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function(_, event, loadedName)
    if event == "ADDON_LOADED" and loadedName == addonName then
        GamepadMailFocusDB = GamepadMailFocusDB or {}
    elseif event == "PLAYER_LOGIN" then
        addon.Focus.Hook()
    end
end)

SLASH_GAMEPADMAILFOCUS1 = "/gpmf"
SlashCmdList.GAMEPADMAILFOCUS = function()
    printToChat("With a controller, the Send Mail tab no longer holds the D-pad in the To field.")
    printToChat("Press A on a field to type in it.")
end
