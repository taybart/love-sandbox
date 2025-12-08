local animation = require("./animation")

local player = {}
player.__index = player

function player:load()
  -- Player
  self.x = (love.graphics.getWidth() / 2) -- This sets the self at the middle of the screen based on the width of the game window.
  self.y = love.graphics.getHeight() - 140 -- Start self above the platform

  self.speed = 200
  self.ground = love.graphics.getHeight() - 140 -- Platform is at bottom with height 20

  self.y_velocity = 0                          -- Whenever the character hasn't jumped yet, the Y-Axis velocity is always at 0.

  self.jump_height = -500                      -- Whenever the character jumps, he can reach this height.
  self.gravity = -1000                         -- Whenever the character falls, he will descend at this rate.
  self.direction = 1

  self.animations = {
    current = "idle",
  }
  self.animations.idle = animation.new("knight/_Idle.png", 120, 80, 0.5)
  self.animations.run = animation.new("knight/_Run.png", 120, 80, 0.5)
  self.animations.jump = animation.new("knight/_Jump.png", 120, 80, 0.5)
  self.ani = animation.new("knight/_Idle.png", 120, 80, 0.5)
end

function player:update(dt)
  local current = "idle"
  if love.keyboard.isDown("d") then
    self.x = self.x + (self.speed * dt)
    current = "run"
    self.direction = 1
  elseif love.keyboard.isDown("a") then
    self.x = self.x - (self.speed * dt)
    current = "run"
    self.direction = -1
  end
  if love.keyboard.isDown("w") or love.keyboard.isDown("space") then
    if self.y_velocity == 0 then
      self.y_velocity = self.jump_height
    end
    current = "jump"
  end
  if self.y_velocity ~= 0 then
    current = "jump"
    self.y = self.y + self.y_velocity * dt
    self.y_velocity = self.y_velocity - self.gravity * dt
  end

  if self.y > self.ground then
    self.y_velocity = 0
    self.y = self.ground
  end

  -- animations

  self.animations.current = current
  self.animations[self.animations.current]:update(dt)
end

function player:draw()
  self.animations[self.animations.current]:draw(self.x, self.y, 0, self.direction * 1.5, 1.5)
end

return {
  new = function()
    local p = {}
    setmetatable(p, player)
    return p
  end,
}
