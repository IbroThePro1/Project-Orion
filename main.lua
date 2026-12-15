-- useful shi: love.graphics.rectangle(mode, x, y, width, height, rx, ry, segments)
local lasterror = nil
-- Jarvis, Initiate Project orion
function love.load()
-- misc variables
love.graphics.setDefaultFilter("nearest", "nearest")
RandomNumber = love.math.random(1, 100)
NotificationDing = love.audio.newSource('Assets/Other/Sounds/NotificationSound.mp3','static')
GameFont = love.graphics.newFont('Assets/Other/Pixel.ttf')
CurrentSaveFile = 1 
--save management stuff
--SaveTable = {}
--SaveTable.character.x = character.x
--SaveTable.character.y = character.y
--SaveTable.character.health = character.health
--SaveTable = Save.Load(SaveFile)
-- load other scripts   
character = require('OtherScripts/character')
lovelyToasts = require('OtherScripts/Library/LovelyToasts')
MainMenu = require('OtherScripts/MainMenu')
Timer = require('OtherScripts/Library/timer')
EscapeMenu = require('OtherScripts/EscapeMenu')
flux = require('OtherScripts/Library/flux')
--collision = require('OtherScripts/')
resources = require('OtherScripts/resources')
-- Use other scripts
character.load()
MainMenu.load()
EscapeMenu.load()
end

function love.update(dt)
    local ok, err = pcall(function()
        character.update(dt)
        lovelyToasts.update(dt)
        Timer.update(dt)
        flux.update(deltatime)
    end)
    if not ok then
        lasterror = err
        print("UPD ERR", err)
    end
end

function love.quit()
    local SaveFile = CurrentSaveFile
    --Save.Load(SaveFile)
end
function love.keypressed(key)
    character.keypressed(key)
    MainMenu.keypressed(key)
    EscapeMenu.keypressed(key)
    if key == 'p' then
       lovelyToasts.show('testing',5)
    end
end

function love.mousepressed(x, y, mouseButton)
    EscapeMenu.mousepressed(x, y, mouseButton)
end

function love.draw()
    local ok, err = pcall(function()
        character.draw()
        lovelyToasts.draw()
        EscapeMenu.draw()
    end)

    if not ok then
        lasterror = err
        print("Draw err", err)
    end

    if lasterror then 
        love.graphics.setColor(1,0.2,0.2)
        love.graphics.print("Error:"..tostring(lasterror), 10, 10)
        love.graphics.setColor(1,1,1)
    end
end