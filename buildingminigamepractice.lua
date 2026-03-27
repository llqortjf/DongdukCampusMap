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
	
	local background = display.newImage("image/배경/솜솜배경/배경_대학원건물.png", display.contentCenterX, display.contentCenterY)

    --local StatusData = jsonParse("json/status.json")
	composer.setVariable("isScriptEnd", false)
    
    local clearButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    clearButton.x, clearButton.y = display.contentWidth * 0.65, display.contentHeight * 0.87
    local failButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    failButton.x, failButton.y = display.contentWidth * 0.85, display.contentHeight * 0.87
    

    function clearButton:tap( event )
        composer.setVariable("minigameClear", true)
        composer.gotoScene("buildingPractice")
    end
    clearButton:addEventListener("tap", clearButton)


    function failButton:tap( event )
        composer.setVariable("minigameClear", false)
        composer.gotoScene("buildingPractice")
    end
    failButton:addEventListener("tap", failButton)

 	sceneGroup:insert(background)
     sceneGroup:insert(clearButton)
     sceneGroup:insert(failButton)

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
