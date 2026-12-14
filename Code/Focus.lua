-- A focused field takes the D-pad and B; the game focuses To on the Send Mail
-- tab and after each mail (SendMailFrame_Reset): released with a controller.
-- No OnGamePadButtonDown: it takes every button and the cursor stops moving.
local _, addon = ...
local Focus = {}
addon.Focus = Focus

function Focus.ControllerInUse()
    return C_InputInterfaceStyle ~= nil and Enum.InputDeviceInterfaceType ~= nil
        and C_InputInterfaceStyle.GetCurrentStyle() == Enum.InputDeviceInterfaceType.Gamepad
end

-- After the game focused To by itself.
function Focus.ReleaseToField()
    if Focus.ControllerInUse() and SendMailNameEditBox:HasFocus() then SendMailNameEditBox:ClearFocus() end
end

function Focus.Hook()
    if not (SendMailFrame and SendMailNameEditBox) or Focus.hooked then return end
    Focus.hooked = true
    SendMailFrame:HookScript("OnShow", Focus.ReleaseToField)
    if type(SendMailFrame_Reset) == "function" then hooksecurefunc("SendMailFrame_Reset", Focus.ReleaseToField) end
end
