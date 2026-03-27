-----------------------------------------------------------------------------------------
--
-- view2.lua
--
-----------------------------------------------------------------------------------------
local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")

function scene:create( event )
    local sceneGroup = self.view
    
    
end

function scene:show( event )
    local sceneGroup = self.view
    local phase = event.phase
    
    local background = display.newImage("image/배경/솜솜배경/배경_춘강내부.png", display.contentCenterX, display.contentCenterY)

    nextScript("building7Start", 1, false)

    function background:tap ( event )
        local isScriptEnd = composer.getVariable("isScriptEnd")
        if(isScriptEnd == true) then
            print("..끝!!!")
            local timer = timer.performWithDelay(500, function()
                composer.gotoScene("library0")
            end)
        end
        
    end
    background:addEventListener("tap", background)

    sceneGroup:insert(background)

    if phase == "will" then
        -- Called when the scene is still off screen and is about to move on screen
    elseif phase == "did" then
        -- Called when the scene is now on screen
        -- 
        -- INSERT code here to make the scene come alive
        -- e.g. start timers, begin animation, play audio, etc.
    end 
end

function scene:hide( event )
    local sceneGroup = self.view
    local phase = event.phase
    
    if event.phase == "will" then
        -- Called when the scene is on screen and is about to move off screen
        --
        -- INSERT code here to pause the scene
        -- e.g. stop timers, stop animation, unload sounds, etc.)
        composer.removeScene("building6Start")
    elseif phase == "did" then
        -- Called when the scene is now off screen
    end
end

function scene:destroy( event )
    local sceneGroup = self.view
    
    -- Called prior to the removal of scene's "view" (sceneGroup)
    -- 
    -- INSERT code here to cleanup the scene
    -- e.g. remove display objects, remove touch listeners, save state, etc.
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene
