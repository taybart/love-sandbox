local animation = require("./animation")

local player = {}
player.__index = player

function player:load(world)
  -- Physics body - position player so feet are on platform
  local startX = love.graphics.getWidth() / 2
  local startY = love.graphics.getHeight() - 95 -- Subtract half height to place feet on platform

  self.body = love.physics.newBody(world, startX, startY, "dynamic")
  self.shape = love.physics.newRectangleShape(50, 80) -- Match sprite size
  self.fixture = love.physics.newFixture(self.body, self.shape, 1)
  self.fixture:setFriction(0.3)
  self.fixture:setRestitution(0.1) -- Slight bounce

  self.body:setFixedRotation(true) -- Prevent rotation

  self.speed = 200
  self.jump_height = 500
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
  local vx, vy = self.body:getLinearVelocity()

  -- Horizontal movement
  if love.keyboard.isDown("s") then
    animation_key = "crouch"
  elseif love.keyboard.isDown("d") then
    animation_key = "run"
    self.direction = 1
    self.body:setLinearVelocity(self.speed, vy)
  elseif love.keyboard.isDown("a") then
    animation_key = "run"
    self.direction = -1
    self.body:setLinearVelocity(-self.speed, vy)
  else
    -- Stop horizontal movement when no keys pressed
    self.body:setLinearVelocity(0, vy)
  end

  -- Jumping
  if love.keyboard.isDown("w") and math.abs(vy) < 10 then -- Only jump when on ground
    animation_key = "jump"
    self.body:setLinearVelocity(vx, -self.jump_height)
  end

  if love.keyboard.isDown("space") then
    animation_key = "attack"
  end

  -- Auto-detect jumping/falling
  if math.abs(vy) > 10 then
    if animation_key ~= "crouch" and animation_key ~= "attack" then
      animation_key = "jump"
    end
  end

  -- animations
  self.animations.current = animation_key
  self.animations[self.animations.current]:update(dt)
end

function player:draw()
  local x, y = self.body:getPosition()
  -- Center sprite on physics body (offset by half sprite dimensions)
  local offsetX = self.direction * 15
  local offsetY = 25

  -- Pass physics body width (50) for proper flip offset calculation
  self.animations[self.animations.current]:draw(x, y, 0, self.direction * 1.5, 1.5, offsetX, offsetY, 50)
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
