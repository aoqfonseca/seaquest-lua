require("player")
require("cenario")
require("inimigos")

function love.load()
	-- Configura a janela
	love.window.setTitle("Seaquest Lua - LÖVE")
	love.window.setMode(800, 600)

	-- Carrega as imagens
	local submarinoSprite = love.graphics.newImage("resources/submarino_sprite.png")
	local fundo = love.graphics.newImage("resources/fundo.png")
	local torpedo = love.graphics.newImage("resources/torpedo.png")
	AguaVivaImg = love.graphics.newImage("resources/aguaviva.png")

	-- inicia cenario
	MeuCenario = Cenario:new(110, fundo)

	-- Inicia o submarino
	MeuSubmarino = Submarino:new(400, 300, MeuCenario, submarinoSprite, torpedo)

	-- contador de geracao de inimigos
	TimeCount = 0
	Inimigos = {}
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
	TimeCount = TimeCount - 100 * dt
	if TimeCount < 0 then
		TimeCount = 0
	end
	for i = #Inimigos, 1, -1 do
		local m = Inimigos[i]
		if m.x > love.graphics.getWidth() or m.estado == "morto" then
			table.remove(Inimigos, i)
		end

		if m.estado == "vivo" then
			for j = #MeuSubmarino.torpedos, 1, -1 do
				local t = MeuSubmarino.torpedos[j]
				if m:verificaSeFuiAtingido(t.x, t.y) then
					table.remove(MeuSubmarino.torpedos, j)
				end
			end
		end
		m:update(dt)
	end
end

function love.draw()
	-- chama e desenha cenario
	MeuCenario:draw()

	-- chama e desenha o submarino
	MeuSubmarino:draw()

	--Gera novo inimigo
	if TimeCount == 0 then
		table.insert(Inimigos, AguaViva:new(300, 10, AguaVivaImg, 150))
		TimeCount = 500
	end

	for i, m in ipairs(Inimigos) do
		m:draw()
	end
end
