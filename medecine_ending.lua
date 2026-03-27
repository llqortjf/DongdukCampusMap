-----------------------------------------------------------------------------------------
--
-- medicine_ending.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
    local sceneGroup = self.view
    
----- ↓ background ----------------------------------------------------------------------
    
     local background = display.newImageRect("image/UI/약학 게임 UI/약학게임_배경.png", display.contentWidth, display.contentHeight)
     background.x, background.y = display.contentWidth/2, display.contentHeight/2
     
-----------------------------------------------------------------------------------------

----- ↓ text ----------------------------------------------------------------------------

    local eText = display.newText("성공!", display.contentWidth*0.47, display.contentHeight*0.43,font)
    eText.size = 300
    eText:setFillColor(0.976,0.388,0.702)

    local glad = display.newImageRect("image/캐릭터전신/주인공 SD 전신_웃음.png",410,625)
    glad.x, glad.y = display.contentWidth*0.67, display.contentHeight*0.45
-----------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------
-------------------------------- 변경된 부분 -----------------------------------------------

local StatusData = jsonParse("json/status.json")

StatusData.buildingClearArray[3] = true
jsonSave("json/status.json", StatusData)

local medecine_timer = timer.performWithDelay(3000, function()
composer.gotoScene("building3Clear")
end)
-----------------------------------------------------------------------------------------

------ ↓ layer group --------------------------------------------------------------------
    
    sceneGroup:insert(background)
    sceneGroup:insert(eText)
    sceneGroup:insert(glad)

-----------------------------------------------------------------------------------------

end


function scene:show( event )
    local sceneGroup = self.view
    local phase = event.phase
    
    
    if phase == "will" then
        -- Called when the scene is still off screen and is about to move on screen
    elseif phase == "did" then
        -- Called when the scene is now on screen
        --
        -- INSERT code here to make the scene come alive
        -- e.g. start timers, begin animation, play audio, etc.
        
        audio.play(finalSound)
        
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
