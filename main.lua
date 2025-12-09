local lick = require("./lick")
lick.reset = true
lick.clearPackages = true
lick.updateAllFiles = true

-- TODO: should this create a player or should we revert to a player.new() invocation
local player = require("./player")
local platform = require("./platform")

local groundPlatform = {}
local platforms = {}
local world = {}
local debugMode = true

function love.load()
  -- Physics world
  love.physics.setMeter(64)
  world = love.physics.newWorld(0, 9.81 * 64, true) -- Earth gravity

  local width = love.graphics.getWidth()
  local height = love.graphics.getHeight()
  -- Create ground platform
  groundPlatform = platform.new(world, width / 2, height - 10, width, 20)

  -- Create additional platforms
  platforms = {
    platform.new(world, width / 2, height - 150, 200, 20),
    platform.new(world, width / 2 + 150, height - 250, 150, 20),
    platform.new(world, width / 2 - 200, height - 300, 180, 20),
  }

  player:load(world)
end

function love.update(dt)
  world:update(dt)
  player:update(dt)
end

function love.keypressed(key)
  player:keypressed(key)
  if key == "f1" then
    debugMode = not debugMode
  end
end

function love.draw()
  love.graphics.setColor(1, 1, 1) -- This sets the platform color to white.

  -- Draw ground platform
  groundPlatform:draw()

  -- Draw additional platforms
  for i = 1, #platforms do
    platforms[i]:draw()
  end

  player:draw()

  -- Debug physics bodies (press F1 to toggle)
  if debugMode then
    love.graphics.setColor(1, 0, 0)

    -- Draw player physics body
    local playerX, playerY = player.body:getPosition()
    love.graphics.rectangle("line", playerX - 25, playerY - 40, 50, 80)
    -- Draw center point
    love.graphics.setColor(0, 1, 0)
    love.graphics.circle("fill", playerX, playerY, 3)

    -- Draw platform physics bodies
    love.graphics.setColor(1, 0, 0)
    groundPlatform:drawDebug()

    for i = 1, #platforms do
      platforms[i]:drawDebug()
    end

    love.graphics.setColor(1, 1, 1) -- Reset color
  end
end
