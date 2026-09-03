local io = require("io")
local os = require("os")
local json = require("json")

-- -----------------------------------------------------------------------------
-- [Your existing Device and AudioDevice classes go here...]
-- -----------------------------------------------------------------------------

-- Helper function to read and decode a JSON file
local function loadConfig(filepath)
  local file = io.open(filepath, "r")
  if not file then
    error("Could not open " .. filepath)
  end
  
  local content = file:read("*a")
  file:close()
  
  -- Decode the JSON string into a Lua table
  return json.decode(content)
end

-- -----------------------------------------------------------------------------
-- Usage
-- -----------------------------------------------------------------------------


-- -----------------------------------------------------------------------------
-- Base Device
-- -----------------------------------------------------------------------------
Device = {}
Device.__index = Device

function Device:new(o)
  o = o or {}
  setmetatable(o, self)
  return o
end

function Device:command(cmd)
  if cmd.callback == nil then
    return os.execute(cmd.command)
  else
    local handle = io.popen(cmd.command)
    local result = handle:read("*a")
    handle:close()
    return cmd.callback(result)
  end
end

function Device:setName(name)
  self.name = name
end

function Device:getName()
  return self.name
end

-- -----------------------------------------------------------------------------
-- AudioDevice (Inherits from Device)
-- -----------------------------------------------------------------------------
AudioDevice = Device:new()
AudioDevice.__index = AudioDevice

function AudioDevice:new(device_name)
  local instance = Device.new(self)
  instance.name = device_name or ""
  return instance
end

function AudioDevice.parseVolume(str)
  local vol = str:match("Volume:%s*([%d%.]+)")
  return vol and math.tointeger(tonumber(vol) * 100) or nil
end

function AudioDevice:getVolume()
  return self.volume
end

function AudioDevice:setVolume(volume)
  self:command({
    command = string.format("wpctl set-volume %s %s",self.name, volume)
  })
  self.volume = self:command({
    command = string.format("wpctl get-volume %s", self.name),
    callback = AudioDevice.parseVolume
  })
end

function AudioDevice:IncreaseVolume()
  self:setVolume(".05+")
end

function AudioDevice:DecreaseVolume()
  self:setVolume(".05-")
end


-- 1. Load the configuration
local config = loadConfig("settings.json")

-- 2. Instantiate devices using the JSON data
local output_device = AudioDevice:new(config.audio_devices.output)
local input_device = AudioDevice:new(config.audio_devices.input)

-- 3. Test it
print("Output set to:", output_device:getName())
output_device:IncreaseVolume()
print("New Output Volume:", output_device:getVolume())

print("Input set to:", input_device:getName())
