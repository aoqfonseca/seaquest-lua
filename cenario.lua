-- Define o cenario
Cenario = {}
Cenario.__index = Cenario

-- contructor
-- w: largura
-- h: altura
-- s: altura onde fica o limite da agua com a superficie
-- i: objeto de imagem para servir como fundo do mar
function Cenario:new(s, i)
	instance = {
		superficie = s,
		alertaAr = false,
		fundo = i,
	}
	setmetatable(instance, Cenario)
	return instance
end

function Cenario:draw()
	-- Limpa a tela (Fundo do mar)
	love.graphics.clear(0, 0.26, 0.66, 0.4)

	-- carrega e desenha a imagem do fundo do mar
	love.graphics.draw(self.fundo, 0, 0, 0, 0.9)

	-- Desenha a superfície da água
	love.graphics.setColor(0.4, 0.8, 1)
	love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), self.superficie)
	love.graphics.setColor(1, 1, 1)

	-- Pisca a tela quando tem alerta de ar ativo
	if self.alertaAr then
		local tempo = love.timer.getTime()
		local transparencia = math.abs(math.sin(tempo * 3)) * 0.63
		love.graphics.setColor(1, 0, 0.83, transparencia)
		love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
	end
end

function Cenario:disparaAlerta()
	self.alertaAr = true
end

function Cenario:desligaAlerta()
	self.alertaAr = false
end
