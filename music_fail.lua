local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	audio.play(musicGame_failSound)

	------- 배경화면 -------
	local bg = display.newImage("image/UI/음악 게임 UI/음악게임_배경2.png")
	bg.x, bg.y = display.contentCenterX, display.contentCenterY

	local text=display.newText("실패", display.contentCenterX-100, display.contentCenterY, font)
	text.size=350
	text:setFillColor(1, 0.185, 0.5)

	local character=display.newImage("image/캐릭터전신/주인공 SD 전신_슬픔.png", display.contentCenterX+250, display.contentCenterY)
	character:scale(0.4, 0.4)
	local StatusData = jsonParse("json/status.json")
    StatusData.stamina = StatusData.stamina - 1
    jsonSave("json/status.json", StatusData)
	sceneGroup:insert(bg)
	sceneGroup:insert(text)
	sceneGroup:insert(character)

	timer.performWithDelay(1000, function()
		if (StatusData.buildingClearArray[5] == true) then
			composer.gotoScene("building5Clear")
		else
			composer.gotoScene("building5Fail")
		end
	
		end)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	
	
	
	
	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
		audio.stop(playBackgroundMusic1)
		audio.stop(playBackgroundMusic2)
		audio.stop(playBackgroundMusic3)
		composer.removeScene("music1")
		composer.removeScene("music2")
		composer.removeScene("music3")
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
		composer.removeScene("music_fail")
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
	-- e.g. remove display objicts, remove touch listeners, save state, etc.
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene