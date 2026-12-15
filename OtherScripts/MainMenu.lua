local MainMenu = {}

function MainMenu.load()
    MainMenu.Background = {}
    MainMenu.Button = {}
    MainMenu.Button.Image = love.graphics.newImage('Assets/Images/Startbutton_Project_Orion.png')
    MainMenu.Button.x =  love.graphics.getWidth() 
    MainMenu.Button.y = love.graphics.getHeight()
    
    MainMenu.Active = false
end

function MainMenu.update(dt)


end
function MainMenu.keypressed(key)
    if MainMenu.Active == true then 
        if key == 'esc' then
            love.event.quit()
        end 
    end
end
function MainMenu.draw()
    if MainMenu.Active == true then
       -- love.graphics.draw(MainMenu.Button.Image,)
        --love.graphics.draw()
    end
end

return MainMenu