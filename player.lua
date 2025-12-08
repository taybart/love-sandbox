local animation = require("./animation")

local player = {}
player.__index = player

function player:load()
  -- Player
  self.x = (love.graphics.getWidth() / 2) -- This sets the self at the middle of the screen based on the width of the game window.
  self.y = love.graphics.getHeight() - 95 -- Start self above the platform

  self.speed = 200
  self.ground = love.graphics.getHeight() - 95 -- Platform is at bottom with height 20

  self.y_velocity = 0                         -- Whenever the character hasn't jumped yet, the Y-Axis velocity is always at 0.

  self.jump_height = -500                     -- Whenever the character jumps, he can reach this height.
  self.gravity = -1000                        -- Whenever the character falls, he will descend at this rate.
  self.direction = 1

  self.animations = {
    current = "idle",
    idle = animation.new("knight/_Idle.png", 120, 80, 0.5, 35, 30, 50, 50),
    run = animation.new("knight/_Run.png", 120, 80, 0.5, 35, 30, 50, 50),
    jump = animation.new("knight/_Jump.png", 120, 80, 0.5, 35, 30, 50, 50),
    crouch = animation.new("knight/_Crouch.png", 120, 80, 0.5, 35, 30, 50, 50),
    attack = animation.new("knight/_Attack.png", 120, 80, 0.5, 35, 30, 100, 50),
  }
end

function player:update(dt)
  local animation_key = "idle"

  if love.keyboard.isDown("s") then
    animation_key = "crouch"
  elseif love.keyboard.isDown("d") then
    animation_key = "run"
    self.direction = 1
    self.x = self.x + (self.speed * dt)
  elseif love.keyboard.isDown("a") then
    animation_key = "run"
    self.direction = -1
    self.x = self.x - (self.speed * dt)
  end
  if love.keyboard.isDown("w") then
    animation_key = "jump"
    if self.y_velocity == 0 then
      self.y_velocity = self.jump_height
    end
  end
  if love.keyboard.isDown("space") then
    animation_key = "attack"
  end

  -- physics
  if self.y_velocity ~= 0 then
    if animation_key ~= "crouch" and animation_key ~= "attack" then
      animation_key = "jump"
    end
    self.y = self.y + self.y_velocity * dt
    self.y_velocity = self.y_velocity - self.gravity * dt
  end
  if self.y > self.ground then
    self.y_velocity = 0
    self.y = self.ground
  end

  -- animations

  self.animations.current = animation_key
  self.animations[self.animations.current]:update(dt)
end

function player:draw()
  self.animations[self.animations.current]:draw(self.x, self.y, 0, self.direction * 1.5, 1.5)
end

function player:keypressed(key)
  if key == "space" then
    -- Reset attack animation when space is first pressed
    self.animations.attack:reset()
  end
end

return {
  new = function()
    local p = {}
    setmetatable(p, player)
    return p
  end,
}
