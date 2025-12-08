local lick = require("./lick")
lick.reset = true
lick.clearPackages = true
lick.updateAllFiles = true

local player = require("./player").new()
local platform = {}

function love.load()
  -- Platform
  platform.width = love.graphics.getWidth() -- Platform as wide as the window
  platform.height = 20                     -- Platform height (thin platform)
  platform.x = 0
  platform.y = love.graphics.getHeight() - platform.height

  player:load()
end

function love.update(dt)
  player:update(dt)
end

function love.keypressed(key)
  player:keypressed(key)
end

function love.draw()
  love.graphics.setColor(1, 1, 1) -- This sets the platform color to white.
  love.graphics.rectangle("fill", platform.x, platform.y, platform.width, platform.height)
  player:draw()
end
