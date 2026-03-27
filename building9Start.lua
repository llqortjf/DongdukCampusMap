-----------------------------------------------------------------------------------------
--
-- view2.lua
--
-----------------------------------------------------------------------------------------
local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")
building4IsScriptEnd = false
building4Index = 0


function scene:create( event )
	local sceneGroup = self.view
	local background = display.newImage("image/배경/솜솜배경/배경_본관건물.png", display.contentCenterX, display.contentCenterY)

	local completeMap = display.newImage("image/동덕지도/해방 후 지도/동덕지도_해방.png", display.contentCenterX, display.contentCenterY)
	completeMap.alpha = 0

	nextScript("building9Start", 1, false)

 	function background:tap ( event )
		local isScriptEnd = composer.getVariable("isScriptEnd")
        if(isScriptEnd == true) then
        	print("..끝!!!")
			local building9_timer = timer.performWithDelay(100, function()
				completeMap.alpha = completeMap.alpha + 0.1
			end, 10)
			
        	local timer = timer.performWithDelay(8000, function()
				composer.setVariable("isScriptEnd", false)
				composer.gotoScene("building9Clear")
			end)
        end
		
    end
    background:addEventListener("tap", background)

 	sceneGroup:insert(background)
	sceneGroup:insert(completeMap)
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
