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
		estado = "vivo",
		frames = {},
		mframes = {},
		mframe = 1,
		frame = 1,
		timer = 0,
		mtimer = 0,
		x = 0,
		y = 0,
	}
	setmetatable(instance, AguaViva)
	local w, h, dt = 120, 80, 30
	for i = 0, 3 do
		table.insert(instance.frames, love.graphics.newQuad(w * i, dt, w, h, instance.sprite:getDimensions()))
	end
	for i = 0, 4 do
		table.insert(instance.mframes, love.graphics.newQuad(w * i, 273, w, h, instance.sprite:getDimensions()))
	end

	instance.y = math.random(hw, love.graphics.getHeight() - h)
	return instance
end

function AguaViva:update(dt)
	if self.estado == "vivo" then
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

	if self.estado == "morrendo" then
		self.mtimer = self.mtimer + dt
		if self.mtimer > 0.1 then
			self.mframe = self.mframe + 1
			if self.mframe > #self.mframes then
				self.mframe = 1
				self.estado = "morto"
			end
			self.mtimer = 0
		end
	end
end

function AguaViva:verificaSeFuiAtingido(x, y)
	if x < self.x + 50 and x > self.x - 50 and y < self.y + 50 and y >= self.y + 3 then
		self.estado = "morrendo"
	end
	return self.estado == "morrendo"
end

function AguaViva:draw()
	local f = self.frames[self.frame]

	if self.estado == "morrendo" then
		f = self.mframes[self.mframe]
	end

	love.graphics.draw(self.sprite, f, self.x, self.y, 0, 0.8)
end
