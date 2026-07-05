local points = 0

local screenheight = 640
local screenwidth = 640

local paddle1x = 0
local paddle1y = 320

local paddle2x = 630
local paddle2y = 320

local ballx = 320
local bally = 320
local ballwidth = 7
local ballspeedx = 200
local ballspeedy = 0

local speed = 200
local paddlewidth = 10
local paddleheight = 60

local gameover = false

function love.load()
    love.window.setMode(screenwidth, screenheight)
    love.graphics.setBackgroundColor(0.1, 0.3, 0.3)
    love.graphics.setNewFont(20)
end

function love.update(dt)
    if love.keyboard.isDown('w') then
        paddle1y = paddle1y - (speed * dt)
    end
    if love.keyboard.isDown('s') then
        paddle1y = paddle1y + (speed * dt)
    end

    if love.keyboard.isDown('up') then
        paddle2y = paddle2y - (speed * dt)
    end
    if love.keyboard.isDown('down') then
        paddle2y = paddle2y + (speed * dt)
    end

    if paddle1y < 0 then
        paddle1y = 0
    elseif (paddle1y + paddleheight) > screenheight then
        paddle1y = screenheight - paddleheight
    end

    if paddle2y < 0 then
        paddle2y = 0
    elseif (paddle2y + paddleheight) > screenheight then
        paddle2y = screenheight - paddleheight
    end

    ballx = ballx - (ballspeedx * dt)
    bally = bally - (ballspeedy * dt)

    if (paddle1x + paddlewidth >= ballx) and (bally > paddle1y and bally < paddle1y + 60) then
        ballspeedx = (ballspeedx + 10) * -1
        local randint = math.random(-1, 1)
        ballspeedy = 45 * randint * -1
        points = points + 1
    end

    if (paddle2x - paddlewidth <= ballx) and (bally > paddle2y and bally < paddle2y + 60) then
        ballspeedx = (ballspeedx + 10) * -1
        local randint = math.random(-1,1)
        ballspeedy = 45 * randint * -1
        points = points + 1
    end
    if bally <= 0 or bally >= screenheight then
        ballspeedy = ballspeedy * -1
    end

    if ballx >= screenwidth or ballx <= 0 then
        speed = 0
        ballx = 320
        bally = 320
        ballspeedx = 0
        ballspeedy = 0
        gameover = true
    end
    if love.mouse.isDown(1) then
        local x, y = love.mouse.getPosition()
        if x >= 220 and x <= 420 and y >= 310 and y <= 380 then
            gameover = false
            speed = 200
            ballx = 320
            bally = 320
            ballspeedx = 200
            ballspeedy = 0
        end
    end
end

function love.draw()
    if gameover then
        love.graphics.setNewFont(30)
        love.graphics.print('Game over!\nyou guys lost', 220, 60)
        love.graphics.print(points, 320, 140)

        love.graphics.rectangle('fill', 220, 310, 200, 70)
        love.graphics.setColor(0,0,0)
        love.graphics.print('try again?', 230, 320)
        love.graphics.setColor(1, 1, 1)
    else
        love.graphics.rectangle('fill', paddle1x, paddle1y, paddlewidth, paddleheight)
        love.graphics.rectangle('fill', paddle2x, paddle2y, paddlewidth, paddleheight)
        love.graphics.circle('fill', ballx, bally, ballwidth, ballwidth)
        love.graphics.print(points, 320, 20)
    end
end
