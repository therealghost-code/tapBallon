display.setStatusBar(display.HiddenStatusBar)

-- ==============================
-- VARIABLES ADAPTABLES
-- ==============================
local W = display.actualContentWidth
local H = display.actualContentHeight
local CX = display.contentCenterX
local CY = display.contentCenterY

local puntuacion = 0
local gravedad = 0.25
local velocidadY = 0
local juegoActivo = false

local escena = display.newGroup()

-- ==============================
-- LIMPIAR ESCENA
-- ==============================
local function limpiarEscena()
    for i = escena.numChildren, 1, -1 do
        escena[i]:removeSelf()
    end
end

-- ==============================
-- GAME OVER
-- ==============================
local function mostrarGameOver()

    juegoActivo = false

    local overlay = display.newRect(escena, CX, CY, W, H)
    overlay:setFillColor(0,0,0,0.7)

    local textoGO = display.newText({
        parent = escena,
        text = "GAME OVER",
        x = CX,
        y = CY - 60,
        font = native.systemFontBold,
        fontSize = 50
    })
    textoGO:setFillColor(1,0.3,0)

    local textoPuntos = display.newText({
        parent = escena,
        text = "Puntos: "..puntuacion,
        x = CX,
        y = CY,
        font = native.systemFontBold,
        fontSize = 30
    })

    local botonReiniciar = display.newRoundedRect(escena, CX, CY + 80, 220, 70, 20)
    botonReiniciar:setFillColor(1,0.5,0)

    local textoReiniciar = display.newText({
        parent = escena,
        text = "REINTENTAR",
        x = botonReiniciar.x,
        y = botonReiniciar.y,
        font = native.systemFontBold,
        fontSize = 24
    })

    botonReiniciar:addEventListener("tap", function()
        limpiarEscena()
        puntuacion = 0
        velocidadY = 0
        gravedad = 0.25
        iniciarJuego()
    end)
end

-- ==============================
-- INICIAR JUEGO
-- ==============================
function iniciarJuego()

    -- Fondo tipo cancha (madera)
    local fondo = display.newRect(escena, CX, CY, W, H)
    fondo:setFillColor(0.82, 0.45, 0.15)

    -- Línea central
    local linea = display.newLine(escena, 0, CY, W, CY)
    linea:setStrokeColor(1,1,1)
    linea.strokeWidth = 4

    -- Marcador
    local marcador = display.newText({
        parent = escena,
        text = "Puntos: 0",
        x = CX,
        y = H*0.08,
        font = native.systemFontBold,
        fontSize = 28
    })

    -- Balón
    local balon = display.newImageRect(escena, "balon.png", W*0.18, W*0.18)
    balon.x = math.random(60, W-60)
    balon.y = -50

    juegoActivo = true

    -- Movimiento
    local function mover()
        if not juegoActivo then return end

        velocidadY = velocidadY + gravedad
        balon.y = balon.y + velocidadY

        if balon.y > H - 40 then
            Runtime:removeEventListener("enterFrame", mover)
            mostrarGameOver()
        end
    end

    -- Tocar balón
    local function tocar(event)
        if event.phase == "began" and juegoActivo then
            puntuacion = puntuacion + 1
            marcador.text = "Puntos: "..puntuacion

            gravedad = gravedad + 0.02

            balon.y = -50
            balon.x = math.random(60, W-60)
            velocidadY = 0
        end
        return true
    end

    Runtime:addEventListener("enterFrame", mover)
    balon:addEventListener("touch", tocar)
end

-- ==============================
-- INICIAR
-- ==============================
iniciarJuego()