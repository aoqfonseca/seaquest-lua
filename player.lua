-- Define o submarino
Submarino = {}
Submarino.__index = Submarino

-- constructor
--  receives the initial position
function Submarino:new(x, y, superficie)
	local imagem = love.graphics.newImage("resources/submarino.png")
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
	local limiteDaAgua = self.superficie - 20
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
	love.graphics.setColor(self.color[1], self.color[2], self.color[3])
	love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end
