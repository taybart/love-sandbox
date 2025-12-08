local animation = {}
animation.__index = animation

function animation:update(dt)
  self.currentTime = self.currentTime + dt
  if self.currentTime >= self.duration then
    self.currentTime = self.currentTime - self.duration
  end
end

function animation:reset()
  self.currentTime = 0
end

function animation:sprite_index(dt)
  return math.floor(self.currentTime / self.duration * #self.quads) + 1
end

function animation:draw(x, y, r, sx, sy, ox, oy)
  -- Handle flipping by adjusting position when sx is negative
  local flipOffset = 0
  if sx and sx < 0 then
    flipOffset = self.spriteWidth
  end
  love.graphics.draw(self.spriteSheet, self.quads[self:sprite_index()], x + flipOffset, y, r, sx, sy, ox, oy)
end

return {
  new = function(image_name, frameWidth, frameHeight, duration, offsetX, offsetY, spriteWidth, spriteHeight)
    local a = {}
    a.spriteSheet = love.graphics.newImage("assets/spritesheets/" .. image_name)
    a.quads = {}

    -- Use provided sprite dimensions or default to frame dimensions
    a.spriteWidth = spriteWidth or frameWidth
    a.spriteHeight = spriteHeight or frameHeight
    a.offsetX = offsetX or 0
    a.offsetY = offsetY or 0

    for y = 0, a.spriteSheet:getHeight() - frameHeight, frameHeight do
      for x = 0, a.spriteSheet:getWidth() - frameWidth, frameWidth do
        local quadX = x + a.offsetX
        local quadY = y + a.offsetY
        -- print(string.format("Creating quad at (%d, %d) size %dx%d", quadX, quadY, a.spriteWidth, a.spriteHeight))
        table.insert(
          a.quads,
          love.graphics.newQuad(quadX, quadY, a.spriteWidth, a.spriteHeight, a.spriteSheet:getDimensions())
        )
      end
    end

    a.duration = duration or 1
    a.currentTime = 0

    setmetatable(a, animation)
    return a
  end,
}
