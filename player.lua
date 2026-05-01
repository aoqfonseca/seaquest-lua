--Define o Torpedo
Torpedo = {}
Torpedo.__index = Torpedo

function Torpedo:new(x, y, velocidade)
	local instance = {
		x = x,
		y = y,
		velocidade = velocidade,
	}

	setmetatable(instance, Torpedo)
	return instance
end

function Torpedo:update(dt)
	self.x = self.x - self.velocidade * dt
end

function Torpedo:draw()
	love.graphics.setColor(1, 0.86, 0)
	love.graphics.rectangle("fill", self.x, self.y, 21, 7)
	love.graphics.setColor(1, 1, 1)
end

-- Define Tanque
Tanque = {}
Tanque.__index = Tanque

function Tanque:new(capacidade, gasto, recuperacao)
	local instance = {
		capacidade = capacidade,
		estado = capacidade,
		gasto = gasto,
		recuperacao = recuperacao,
	}
	setmetatable(instance, Tanque)
	return instance
end

function Tanque:recupera(dt)
	self.estado = self.estado + self.recuperacao * dt
	if self.estado > self.capacidade then
		self.estado = self.capacidade
	end
end

function Tanque:gasta(dt)
	self.estado = self.estado - self.gasto * dt
	if self.estado < 0 then
		self.estado = 0
	end
end

function Tanque:alerta()
	return self.estado <= self.capacidade / 2
end

function Tanque:draw()
	-- Barra vermelha de fundo (mostra o máximo)
	local largura = love.graphics.getWidth()
	local altura = love.graphics.getHeight()
	local x = largura - 120
	local x2 = 100

	love.graphics.setColor(0.8, 0, 0)
	love.graphics.rectangle("fill", x, 560, x2, 20)

	-- Barra verde na frente (mostra o atual)
	-- Calculamos a largura proporcional ao O2 atual
	local larguraVerde = (self.estado / self.capacidade) * x2
	love.graphics.setColor(0, 0.8, 0.2)
	love.graphics.rectangle("fill", x, 560, larguraVerde, 20)

	-- Texto "O2" ao lado da barra
	love.graphics.setColor(1, 1, 1)
	-- Aumenta um pouco a fonte padrão temporariamente para ficar mais legível
	love.graphics.setNewFont(16)
	love.graphics.print("O2:", x - 30, 561)
end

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
		superficie = superficie,
		sprite = imagem,
		velocidadeTorpedo = 500,
		tanque = Tanque:new(100, 4, 3),
		torpedos = {},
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

	for i = #self.torpedos, 1, -1 do
		local t = self.torpedos[i]
		t:update(dt)
		if t.x + 21 < 0 then
			table.remove(self.torpedos, i)
		end
	end

	self:atualizaOxigenio(dt)
end

function Submarino:atualizaOxigenio(dt)
	if self.y <= self.superficie - 50 then
		self.tanque:recupera(dt)
	else
		self.tanque:gasta(dt)
	end
end

function Submarino:draw()
	local angle = math.rad(0)
	local scale = 0.21
	love.graphics.draw(self.sprite, self.x, self.y, angle, scale)
	for i, t in ipairs(self.torpedos) do
		t:draw()
	end
	self.tanque:draw()

	if self.tanque:alerta() and self.y > self.superficie - 50 then
		local tempo = love.timer.getTime()
		local transparencia = math.abs(math.sin(tempo * 3)) * 0.63
		love.graphics.setColor(1, 0, 0.83, transparencia)
		love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
	end
end

function Submarino:atira()
	local torpedo = Torpedo:new(self.x - 10, self.y + 80, self.velocidadeTorpedo)
	table.insert(self.torpedos, torpedo)
end
