AguaViva = {}
AguaViva.__index = AguaViva

-- constructor
-- spanlife: quantidade de vida
-- dano: quanto de vida ela perde por tiro acertado
-- image: imagem objeto com o sprite dela
-- altura da agua no cenário
function AguaViva:new(s, d, i, hw)
	local instance = {
		vida = s,
		dano = d,
		sprite = i,
		estado = "viva",
		frames = {},
		frame = 1,
		timer = 0,
		x = 0,
		y = 0,
	}
	setmetatable(instance, AguaViva)
	local w, h, dt = 120, 80, 30
	for i = 0, 3 do
		table.insert(instance.frames, love.graphics.newQuad(w * i, dt, w, h, instance.sprite:getDimensions()))
	end
	instance.y = math.random(hw, love.graphics.getHeight() - h)
	return instance
end

function AguaViva:update(dt)
	self.timer = self.timer + dt
	if self.timer > 0.1 then
		self.frame = self.frame + 1
		if self.frame > #self.frames then
			self.frame = 1
		end
		self.timer = 0
	end

	self.x = self.x + 100 * dt
end

function AguaViva:draw()
	love.graphics.draw(self.sprite, self.frames[self.frame], self.x, self.y, 0, 0.8)
end
