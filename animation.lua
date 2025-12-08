local animation = {}
animation.__index = animation

function animation:update(dt)
  self.currentTime = self.currentTime + dt
  if self.currentTime >= self.duration then
    self.currentTime = self.currentTime - self.duration
  end
end

function animation:sprite_index(dt)
  return math.floor(self.currentTime / self.duration * #self.quads) + 1
end

function animation:draw(...)
  love.graphics.draw(self.spriteSheet, self.quads[self:sprite_index()], ...)
end

return {
  new = function(image_name, width, height, duration)
    local a = {}
    a.spriteSheet = love.graphics.newImage("assets/spritesheets/" .. image_name)
    a.quads = {}

    for y = 0, a.spriteSheet:getHeight() - height, height do
      for x = 0, a.spriteSheet:getWidth() - width, width do
        table.insert(a.quads, love.graphics.newQuad(x, y, width, height, a.spriteSheet:getDimensions()))
      end
    end

    a.duration = duration or 1
    a.currentTime = 0

    setmetatable(a, animation)
    return a
  end,
}
