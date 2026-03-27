-----------------------------------------------------------------------------------------
--
-- fail.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newImage("image/UI/컴과 게임 UI/컴과 설명창 배경.png", display.contentCenterX, display.contentCenterY)
	local text = display.newText("실패", display.contentCenterX - 100, display.contentCenterY - 30, font, 350)
	text:setFillColor(1, 0.185, 0.5)
	local character = display.newImageRect("image/캐릭터전신/주인공 SD 전신_슬픔.png", 328, 500)
	character.x, character.y = display.contentCenterX + 200, display.contentCenterY - 30

	timer.performWithDelay(3000, function()
		composer.gotoScene("building6Fail")
	end)

 	sceneGroup:insert(background)
 	sceneGroup:insert(text)
 	sceneGroup:insert(character)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	local StatusData = jsonParse("json/status.json")
    StatusData.stamina = StatusData.stamina - 1
    jsonSave("json/status.json", StatusData)
    
	
	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
		audio.stop(playBackgroundMusic)
		composer.removeScene("computerScience0")
		composer.removeScene("computerScience1")
		composer.removeScene("computerScience2")
		composer.removeScene("computerScience3")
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
		composer.removeScene("fail_cs")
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