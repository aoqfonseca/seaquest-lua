--Define o Torpedo
Torpedo = {}
Torpedo.__index = Torpedo

-- constructor
-- x,y initial position
-- image torpedo
function Torpedo:new(x, y, i)
	local instance = {
		x = x,
		y = y,
		image = i,
		velocidade = 200,
	}

	setmetatable(instance, Torpedo)
	return instance
end

function Torpedo:update(dt)
	self.x = self.x - self.velocidade * dt
end

function Torpedo:draw()
	local angle = math.rad(180)
	local scale = 0.3
	love.graphics.draw(self.image, self.x, self.y, angle, scale)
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
	return self.estado <= self.capacidade / 3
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
--  sprite submarino image
--  sprite torpedo image
function Submarino:new(x, y, c, imagem, ip)
	local instance = {
		x = x,
		y = y,
		width = 60,
		height = 30,
		speed = 300,
		sprite = imagem,
		spriteTorpedo = ip,
		tanque = Tanque:new(100, 2, 3),
		cenario = c,
		torpedos = {},
		coolDown = 100,
		tempoDisparo = 0,
	}
	setmetatable(instance, Submarino)
	return instance
end

function Submarino:update(dt)
	local limiteDaAgua = self.cenario.superficie - 20
	local limiteFundo = self.sprite:getHeight() * 0.2

	if love.keyboard.isDown("up") and self.y > limiteDaAgua then
		self.y = self.y - self.speed * dt
	end
	if love.keyboard.isDown("down") and self.y < (love.graphics.getHeight() - limiteFundo) then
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
	self:resfriaArmas(dt)
end

function Submarino:resfriaArmas(dt)
	self.tempoDisparo = self.tempoDisparo - self.coolDown * dt
	if self.tempoDisparo < 0 then
		self.tempoDisparo = 0
	end
end

function Submarino:atualizaOxigenio(dt)
	if self.y <= self.cenario.superficie - 10 then
		self.tanque:recupera(dt)
	else
		self.tanque:gasta(dt)
	end
	if self.tanque:alerta() and self.y > self.cenario.superficie - 50 then
		self.cenario:disparaAlerta()
	else
		self.cenario:desligaAlerta()
	end
end

function Submarino:draw()
	local angle = math.rad(0)
	local scale = 0.2
	love.graphics.draw(self.sprite, self.x, self.y, angle, scale)

	for i, t in ipairs(self.torpedos) do
		t:draw()
	end

	self.tanque:draw()
end

function Submarino:atira()
	if self.tempoDisparo > 0 then
		return
	end

	if self.y <= self.cenario.superficie - 10 then
		return
	end

	local tx = self.y + (self.sprite:getHeight() - 50) * 0.2
	local torpedo = Torpedo:new(self.x + 20, tx, self.spriteTorpedo)
	table.insert(self.torpedos, torpedo)
	self.tempoDisparo = 100
end
