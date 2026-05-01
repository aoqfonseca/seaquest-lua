require("player")
require("cenario")

function love.load()
	-- Configura a janela
	love.window.setTitle("Seaquest Lua - LÖVE")
	love.window.setMode(800, 600)

	-- Carrega as imagens
	local submarinoSprite = love.graphics.newImage("resources/submarino_sprite.png")
	local fundo = love.graphics.newImage("resources/fundo.png")

	-- inicia cenario
	MeuCenario = Cenario:new(110, fundo)

	-- Inicia o submarino
	MeuSubmarino = Submarino:new(400, 300, MeuCenario, submarinoSprite)
end

function love.keypressed(key)
	if key == "space" then
		MeuSubmarino:atira()
	end
end

-- love.update: Executado a cada frame (dezenas de vezes por segundo)
-- O 'dt' (Delta Time) garante que o jogo rode na mesma velocidade em qualquer PC
function love.update(dt)
	MeuSubmarino:update(dt)
end

function love.draw()
	-- chama e desenha cenario
	MeuCenario:draw()

	-- chama e desenha o submarino
	MeuSubmarino:draw()
end
