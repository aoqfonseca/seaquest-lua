require("player")

function love.load()
	-- Configura a janela
	love.window.setTitle("Seaquest Lua - LÖVE")
	love.window.setMode(800, 600)

	-- Carrega as imagens
	local submarinoSprite = love.graphics.newImage("resources/submarino_sprite.png")
	fundo = love.graphics.newImage("resources/fundo.png")

	-- Inicia o submarino
	meuSubmarino = Submarino:new(400, 300, 110, submarinoSprite)
end

function love.keypressed(key)
	if key == "space" then
		meuSubmarino:atira()
	end
end

-- love.update: Executado a cada frame (dezenas de vezes por segundo)
-- O 'dt' (Delta Time) garante que o jogo rode na mesma velocidade em qualquer PC
function love.update(dt)
	meuSubmarino:update(dt)
end

function love.draw()
	-- Limpa a tela (Fundo do mar)
	love.graphics.clear(0, 0.26, 0.66, 0.4)

	love.graphics.draw(fundo, 0, 0, 0, 0.9)

	-- Desenha a superfície da água
	love.graphics.setColor(0.4, 0.8, 1)
	love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), 110)
	love.graphics.setColor(1, 1, 1)

	-- chama e desenha o submarino
	meuSubmarino:draw()
end
