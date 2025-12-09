local lick = require("./lick")
lick.reset = true
lick.clearPackages = true
lick.updateAllFiles = true

local player = require("./player").new()
local platform = {}
local world = nil
local debugMode = true

function love.load()
  -- Physics world
  love.physics.setMeter(64)
  world = love.physics.newWorld(0, 9.81 * 64, true) -- Earth gravity

  -- Platform physics
  platform.body = love.physics.newBody(world, love.graphics.getWidth() / 2, love.graphics.getHeight() - 10, "static")
  platform.shape = love.physics.newRectangleShape(love.graphics.getWidth(), 20)
  platform.fixture = love.physics.newFixture(platform.body, platform.shape)

  -- Visual platform (for drawing)
  platform.width = love.graphics.getWidth()
  platform.height = 20
  platform.x = 0
  platform.y = love.graphics.getHeight() - platform.height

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
  love.graphics.rectangle("fill", platform.x, platform.y, platform.width, platform.height)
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

    -- Draw platform physics body
    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle(
      "line",
      platform.body:getX() - platform.width / 2,
      platform.body:getY() - 10,
      platform.width,
      20
    )

    love.graphics.setColor(1, 1, 1) -- Reset color
  end
end
