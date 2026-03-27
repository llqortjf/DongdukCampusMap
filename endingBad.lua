-----------------------------------------------------------------------------------------
--
-- building6Clear.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")

function scene:create( event )
	local sceneGroup = self.view
	local phase = event.phase

	local StatusData = jsonParse("json/status.json")
	local background = display.newImage("image/배경/솜솜배경/배경_본관건물.png", display.contentCenterX, display.contentCenterY)
    local endingBadImage = display.newImage("image/엔딩_배드엔딩.png", display.contentCenterX, display.contentCenterY)
    endingBadImage.alpha = 0

    sceneGroup:insert(background)
    sceneGroup:insert(endingBadImage)

	local endingBadIndex = 0
	nextScript("endingBad", 1, false)
    function background:tap ( event )


        isScriptEnd = composer.getVariable("isScriptEnd")
        if (isScriptEnd == true) then
			
			endingBadImage.alpha = 1
		endingBadIndex = 1
                
            
        end
		if (endingBadIndex == 1) then
			StatusData.stamina = 1
            jsonSave("json/status.json", StatusData)
			local badTimer = timer.performWithDelay(3000, function()
				composer.gotoScene("mainScene")
			end)
		end
    end
    background:addEventListener("tap", background)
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
		composer.removeScene("endingBad")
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