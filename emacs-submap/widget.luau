--!nonstrict
-- Visible only while Umbriel's "emacs" submap is active.

local SUBMAP = "emacs"
local ICON = "/usr/share/icons/hicolor/scalable/apps/emacs.svg"
local SIZE = 18

barWidget.setImage(ICON, false, SIZE)
barWidget.setTooltip("Emacs: e frame · b iBuffer · d Dired · v vterm · Esc")
barWidget.setVisible(false)

noctalia.compositor.subscribe({ events = { "submap" } }, function(event, data)
  -- "reset" (stream dropped) and "error" hide the icon until a fresh snapshot.
  barWidget.setVisible(event == "submap" and data == SUBMAP)
end)
