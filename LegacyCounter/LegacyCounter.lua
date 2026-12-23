-- Legacy Counter: a minimal manual counter for WoW: Forever (1.60.1).
-- Uses UI textures and APIs available in the modern client used by Forever.

local addonName = ...
local count = 0
local db

local frame = CreateFrame("Frame", "LegacyCounterFrame", UIParent, "BackdropTemplate")
frame:SetSize(150, 62)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetFrameStrata("MEDIUM")
frame:SetClampedToScreen(true)
frame:SetMovable(true)
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true,
    tileSize = 32,
    edgeSize = 24,
    insets = { left = 8, right = 8, top = 8, bottom = 8 },
})
frame:SetBackdropColor(0.03, 0.07, 0.16, 0.98)

local number = frame:CreateFontString(nil, "OVERLAY")
number:SetFont("Fonts\\FRIZQT__.TTF", 30, "OUTLINE")
number:SetTextColor(1, 0.82, 0.3)
number:SetJustifyH("CENTER")
number:SetPoint("CENTER", frame, "CENTER", 0, 0)
number:SetText("0")

local minus = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
minus:SetSize(32, 30)
minus:SetPoint("RIGHT", number, "LEFT", -12, 0)
minus:SetText("-")
minus:GetFontString():SetFont("Fonts\\FRIZQT__.TTF", 19, "OUTLINE")

local plus = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
plus:SetSize(32, 30)
plus:SetPoint("LEFT", number, "RIGHT", 12, 0)
plus:SetText("+")
plus:GetFontString():SetFont("Fonts\\FRIZQT__.TTF", 19, "OUTLINE")

local function Refresh()
    number:SetText(tostring(count))
    local digitWidth = number:GetStringWidth()
    -- Fixed side padding (buttons + gaps + border), variable number width.
    frame:SetWidth(math.max(150, math.ceil(digitWidth + 120)))
end

local function SetCount(value)
    count = math.max(0, math.floor(tonumber(value) or 0))
    if db then db.count = count end
    Refresh()
end

minus:SetScript("OnClick", function() SetCount(count - 1) end)
plus:SetScript("OnClick", function() SetCount(count + 1) end)

frame:SetScript("OnDragStart", function(self)
    self:StartMoving()
end)
frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if not db then return end
    local point, _, relativePoint, x, y = self:GetPoint(1)
    db.point, db.relativePoint, db.x, db.y = point, relativePoint, x, y
end)

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(self, event, loadedAddon)
    if loadedAddon ~= addonName then return end
    if type(LegacyCounterDB) ~= "table" then LegacyCounterDB = {} end
    db = LegacyCounterDB
    SetCount(db.count or 0)
    if db.point then
        frame:ClearAllPoints()
        frame:SetPoint(db.point, UIParent, db.relativePoint or db.point, db.x or 0, db.y or 0)
    end
    if db.hidden then frame:Hide() end
    self:UnregisterEvent("ADDON_LOADED")
end)

SLASH_LEGACYCOUNTER1 = "/legacycounter"
SLASH_LEGACYCOUNTER2 = "/lc"
SlashCmdList.LEGACYCOUNTER = function(input)
    local command, argument = (input or ""):match("^%s*(%S*)%s*(.-)%s*$")
    command = command:lower()
    if command == "reset" then
        SetCount(0)
    elseif command == "set" and tonumber(argument) then
        SetCount(tonumber(argument))
    elseif command == "hide" then
        frame:Hide()
        if db then db.hidden = true end
    elseif command == "show" then
        frame:Show()
        if db then db.hidden = false end
    elseif command == "" or command == "toggle" then
        if frame:IsShown() then frame:Hide() else frame:Show() end
        if db then db.hidden = not frame:IsShown() end
    else
        print("|cffffd766Legacy Counter|r: /lc (toggle), /lc show, /lc hide, /lc reset, /lc set 123")
    end
end

Refresh()
