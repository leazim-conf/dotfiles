---------------
--   APPS    --
---------------

local terminal = "kitty"
local launcher = "wofi --show drun --style ~/.config/wofi/themes/basic5c.css"
local browser  = "firefox"
local discord  = "discord"


local increase = "wpctl set-volume @DEFAULT_SINK@ .05+"
local decrease = "wpctl set-volume @DEFAULT_SINK@ .05-"

local mainMod = "SUPER"


-------------------
--   TERMINAL    --
-------------------
-- Open Terminal
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

-- Open floating term
hl.bind(mainMod .. " + SHIFT + Return", function()
  hl.exec_cmd(terminal, { float = true, center = true })
end)

-- Launcher apps
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(launcher))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(discord))

-- Run commands
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(increase), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(decrease), { repeating = true })
-------------------
--    WINDOWS    --
-------------------
-- Close 
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Kill aplicatin
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.kill())

-- Switch beteween tiled and floating
hl.bind(mainMod .. " + S", hl.dsp.window.float({ action = "toggle" }))

-- Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Force tiled
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "unset" }))

-- Pseudo-tiled
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.window.pseudo({ action = "toggle" }))

-- Switch with master window
hl.bind(mainMod .. " + G", hl.dsp.layout("swapwithmaster"))

--------------------
--      FOCUS     --
--------------------
-- Focus with HJKL
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Focus with arrows
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Last Window / Last Workspace
hl.bind(mainMod .. " + Tab",   hl.dsp.focus({ last = true }))
hl.bind(mainMod .. " + grave", hl.dsp.focus({ workspace = "previous" }))

-------------------
--     SWAP      --
-------------------
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-------------------
--  WORKSPACES   --
-------------------
-- Go to Next/Prev workspace
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.focus({ workspace = "e-1" }))

-- Send Window to next/prev workspace
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ workspace = "e-1" }))

-- Workspaces/Move to 1-10 
for i = 1, 10 do
  local key = i % 10
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = tostring(i) }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i) }))
end

-------------------
-- RESIZE / MOVE --
-------------------
hl.bind(mainMod .. " + ALT + l", hl.dsp.window.resize({ x = 20,  y = 0,  relative = true }), { repeating = true } )
hl.bind(mainMod .. " + ALT + h", hl.dsp.window.resize({ x = -20, y = 0,  relative = true }),   { repeating = true })
hl.bind(mainMod .. " + ALT + k", hl.dsp.window.resize({ x = 0,   y = -20, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + j", hl.dsp.window.resize({ x = 0,   y = 20,  relative = true }),  { repeating = true })

  -- With mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

------------------
--    SYSTEM    --
------------------
-- Quit Hyprland
hl.bind(mainMod .. " + ALT + Q", hl.dsp.exit())

-- Reload
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd("hyprctl reload"))
