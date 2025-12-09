local platform = {}
platform.__index = platform

function platform.new(world, x, y, width, height)
  local p = {}
  setmetatable(p, platform)
  
  -- Physics body
  p.body = love.physics.newBody(world, x, y, "static")
  p.shape = love.physics.newRectangleShape(width, height)
  p.fixture = love.physics.newFixture(p.body, p.shape)
  
  -- Visual properties
  p.width = width
  p.height = height
  p.x = x - width / 2  -- Convert center position to top-left for drawing
  p.y = y - height / 2
  
  return p
end

function platform:draw()
  love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

function platform:drawDebug()
  love.graphics.setColor(1, 0, 0)
  love.graphics.rectangle(
    "line",
    self.body:getX() - self.width / 2,
    self.body:getY() - self.height / 2,
    self.width,
    self.height
  )
end

return platform