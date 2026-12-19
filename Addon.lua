-- tdBag2_Glass.lua
-- @Author : Dencer (tdaddon@163.com)
-- @Link   : https://dengsir.github.io
-- @Date   : 4/25/2020, 3:07:22 AM
--
local Addon = tdBag2
if not Addon then
    return
end

local BORDER_COLORS = {
    bag = {r = 1, g = 1, b = 1},
    bank = {r = 1, g = 0.82, b = 0},
    mail = {r = 1, g = 0.5, b = 0.5},
    equip = {r = 0, g = 1, b = 0},
    ['global-search'] = {r = 0, g = 1, b = 1},
}

-- what the bag buttons have to leave for the search box in their row
local SEARCH_BOX_MIN_WIDTH = 80

Addon:RegisterStyle('Glass', {
    overrides = {
        ItemBase = {EMPTY_SLOT_TEXTURE = [[]]},

        Frame = { --
            TEMPLATE = 'tdBag2GlassBaseFrameTemplate',

            UpdateBorder = function(self)
                local color = BORDER_COLORS[self.meta.bagId]
                self:SetBackdropBorderColor(color.r, color.g, color.b)
            end,
        },

        PluginFrame = { --
            BUTTON_TEMPLATE = 'tdBag2GlassToggleButtonTemplate',
            SPACING = 2,
        },

        TitleContainer = { --
            SCROLL_TEMPLATE = 'tdBag2GlassScrollFrameTemplate',
        },

        ContainerFrame = {
            TEMPLATE = 'tdBag2GlassFrameTemplate',

            -- tdBag2 2.3.19.x (WoW Forever) draws the bottom strip of Blizzard's button frame from code, for every style
            CreateBottomBorder = function()
            end,

            -- tdBag2 2.3.19.x (WoW Forever) shrinks the bag buttons until they end left of the plugin buttons. Here the
            -- plugin buttons are in the title row, so that always ended in the smallest size. The bag buttons share their
            -- row with the search box only.
            FitBagFrame = function(self)
                local bagFrame = self.BagFrame
                if bagFrame.FitWidth and bagFrame:IsShown() then
                    bagFrame:FitWidth(self:GetWidth() - 8 - 6 - SEARCH_BOX_MIN_WIDTH - 6)
                end
            end,

            PlaceSearchBox = function(self)
                self.SearchBox:Show()

                if self.BagFrame:IsShown() then
                    self.SearchBox:SetPoint('RIGHT', self.BagFrame, 'LEFT', -6, 0)
                else
                    self.SearchBox:SetPoint('RIGHT', self, 'TOPRIGHT', -6, -45)
                end
            end,
        },

        EquipFrame = { --
            CENTER_TEMPLATE = 'tdBag2GlassEquipContainerCenterFrameTemplate',
        },
    },

    hooks = {
        Frame = {
            Constructor = function(self)
                self:SetBackdrop{
                    bgFile = [[Interface\Tooltips\UI-Tooltip-Background]],
                    edgeFile = [[Interface\Tooltips\UI-Tooltip-Border]],
                    tile = true,
                    edgeSize = 12,
                    tileSize = 12,
                    insets = {left = 3, right = 3, top = 3, bottom = 3},
                }
                self:SetBackdropColor(0, 0, 0, 0.8)
            end,
        },

        ContainerFrame = {
            PlacePluginFrame = function(self, ...)
                if not self.meta.profile.pluginButtons then
                    self.PluginFrame:SetWidth(0.1)
                end
            end,
        },

        GlobalSearchFrame = {
            Constructor = function(self, ...)
                self.TitleFrame:SetPoint('TOPLEFT', 8, -8)
            end,
        },

        SearchBox = {
            Constructor = function(self)
                local color = BORDER_COLORS[self.meta.bagId]
                self:SetBackdropBorderColor(color.r, color.g, color.b)
            end,
        },
    },
})
