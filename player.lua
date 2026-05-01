-- Define o submarino
Submarino = {}
Submarino.__index = Submarino

-- constructor
--  receives the initial position
function Submarino:new(x, y, superficie, imagem)
	local instance = {
		x = x,
		y = y,
		width = 60,
		height = 30,
		speed = 300,
		color = { 1, 0.86, 0 },
		superficie = superficie,
		sprite = imagem,
		velocidadeTorpedo = 500,
	}
	setmetatable(instance, Submarino)
	return instance
end

function Submarino:update(dt)
	local limiteDaAgua = self.superficie - 70
	if love.keyboard.isDown("up") and self.y > limiteDaAgua then
		self.y = self.y - self.speed * dt
	end
	if love.keyboard.isDown("down") and self.y < (love.graphics.getHeight() - self.height) then
		self.y = self.y + self.speed * dt
	end
	if love.keyboard.isDown("left") and self.x > 0 then
		self.x = self.x - self.speed * dt
	end
	if love.keyboard.isDown("right") and self.x < (love.graphics.getWidth() - self.width) then
		self.x = self.x + self.speed * dt
	end
end

function Submarino:draw()
	local angle = math.rad(0)
	local scale = 0.21
	love.graphics.draw(self.sprite, self.x, self.y, angle, scale)
end
