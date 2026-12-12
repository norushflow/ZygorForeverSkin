local _, ns = ...

-- The skin follows the look of the active UI: NoRushFlow, ElvUI or EllesmereUI (in that order).
-- Without one of them the bronze palette from Style.lua stays. Colour tables are rewritten in place,
-- so every Zygor style that already points at them follows a later change.
local color = ns.color
local fallback = {}
for key, value in pairs(color) do fallback[key] = {value[1], value[2], value[3], value[4]} end

local inter = "Interface\\AddOns\\NoRushFlow\\Shared\\Media\\Inter-SemiBold.ttf"
ns.inter = inter
-- The fixed Retail UI of NoRushFlow sets its texts in Fira Sans Condensed.
local fira = "Interface\\AddOns\\NoRushFlow\\Retail\\Media\\FiraSansCondensed-Medium.ttf"
local function loaded(name)
    local isLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
    return isLoaded and isLoaded(name) or false
end

local function rgb(value)
    if type(value) ~= "table" then return end
    local r, g, b, a = value[1], value[2], value[3], value[4]
    if type(r) ~= "number" or type(g) ~= "number" or type(b) ~= "number" then return end
    return {r, g, b, type(a) == "number" and a or 1}
end

local function shade(c, amount, alpha)
    local function channel(v) return math.max(0, math.min(1, v + amount)) end
    return {channel(c[1]), channel(c[2]), channel(c[3]), alpha or c[4]}
end

local function withAlpha(c, alpha) return {c[1], c[2], c[3], alpha} end

-- A palette from one accent, a window colour, a border and a text colour. Shared by ElvUI and EllesmereUI.
local function build(window, border, accent, text, font)
    local palette = {
        window = withAlpha(window, math.max(window[4], .92)),
        inset = shade(window, -.025, .94),
        header = shade(window, .06, .92),
        border = border,
        bronze = accent,
        gold = accent,
        text = text or {.95, .95, .95, 1},
        muted = {.72, .72, .72, 1},
        disabled = {.50, .50, .50, 1},
        button = shade(window, .09, 1),
        hover = shade(window, .17, 1),
        highlight = withAlpha(accent, .18),
        selected = shade(window, .12, 1),
        flat = true,
        font = font,
    }
    return palette
end

local function fromNoRushFlow()
    if not (loaded("NoRushFlow") and type(NoRushFlow_GetDesign) == "function") then return end
    local ok, name, c = pcall(NoRushFlow_GetDesign)
    if not ok then return end
    if name == "blizzard" then
        -- Forever: the standard Blizzard look and client font.
        return {window = {.04, .035, .03, .96}, inset = {.02, .018, .015, .94}, header = {.10, .085, .06, .9},
            border = {.42, .38, .30, 1}, bronze = {.62, .50, .26, 1}, gold = {1, .82, 0, 1}, text = {1, 1, 1, 1},
            muted = {.78, .72, .60, 1}, button = {.16, .14, .10, 1}, hover = {.26, .22, .14, 1},
            highlight = {1, .82, 0, .18}, selected = {.22, .18, .10, 1}, flat = true, font = false}
    end
    if type(c) ~= "table" or not (c.night and c.inset and c.rim and c.amber and c.ink) then return end
    return {window = withAlpha(c.night, .96), inset = c.inset, header = withAlpha(c.raised or c.surface, .92),
        border = c.rim, bronze = c.rimBright or c.rim, gold = c.amber, text = c.ink, muted = c.muted or c.ink,
        disabled = c.disabled or c.muted or c.ink, button = c.surface or c.raised, hover = c.raised or c.surface,
        highlight = withAlpha(c.mint or c.amber, .18), selected = c.raised or c.surface,
        flat = true, font = fira, topLine = true}
end

local function fromElvUI()
    local ui = ElvUI
    local E = type(ui) == "table" and ui[1]
    local media = type(E) == "table" and E.media
    if type(media) ~= "table" then return end
    local window = rgb(media.backdropfadecolor) or rgb(media.backdropcolor)
    local border = rgb(media.bordercolor)
    local accent = rgb(media.rgbvaluecolor)
    if not (window and border and accent) then return end
    return build(window, border, accent, nil, type(media.normFont) == "string" and media.normFont or nil)
end

local ellesmere
local function fromEllesmere()
    local S = ellesmere
    if type(S) ~= "table" or not (S.GetPanelColor and S.GetAccentColor) then return end
    local ok, r, g, b, a = pcall(S.GetPanelColor)
    if not (ok and type(r) == "number") then return end
    local window = {r, g, b, type(a) == "number" and a or .95}
    local ok2, ar, ag, ab = pcall(S.GetAccentColor)
    if not (ok2 and type(ar) == "number") then return end
    local font
    if S.GetFont then
        local ok3, path = pcall(S.GetFont)
        if ok3 and type(path) == "string" then font = path end
    end
    return build(window, shade(window, .14, .9), {ar, ag, ab, 1}, nil, font)
end

function ns.ResolveTheme()
    return fromNoRushFlow() or fromElvUI() or fromEllesmere()
end

-- Writes the palette into the shared colour tables. Returns the font the theme asks for
-- (nil = no preference, false = client font).
function ns.SetPalette(palette)
    for key, base in pairs(fallback) do
        local source = palette and palette[key] or base
        local target = color[key]
        target[1], target[2], target[3], target[4] = source[1], source[2], source[3], source[4] or 1
    end
    ns.flat = palette and palette.flat or false
    ns.themeFont = palette and palette.font
    ns.topLine = palette and palette.topLine or false
    return ns.themeFont
end

-- EllesmereUI hands out its API only inside the callback, which runs once at login and only while
-- skinning is on for this add-on. Look changes call back into Core.
local eui = EllesmereUI
if type(eui) == "table" and eui.RegisterSkin then
    eui.RegisterSkin("ZygorForeverSkin", function(S)
        ellesmere = S
        if ns.RefreshTheme then ns.RefreshTheme() end
        if type(S.OnLooksChanged) == "function" then
            pcall(S.OnLooksChanged, function() if ns.RefreshTheme then ns.RefreshTheme() end end)
        end
    end)
end
