-----------------------------------------------------------------------------------------
--
-- ending.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

local lose = audio.loadSound("BGM/실패.mp3")

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newImageRect("image/UI/숭인관게임 UI/국기게임_배경.png", display.contentWidth, display.contentHeight)
 	background.x, background.y = display.contentWidth/2, display.contentHeight/2
	sceneGroup:insert(background)
	

	local som = display.newImageRect("image/캐릭터전신/주인공 SD 전신_슬픔.png", 328, 500)
	som.x, som.y = display.contentWidth*0.64, display.contentHeight*0.52
	sceneGroup:insert(som)

 	local endingText = display.newText("실패", display.contentWidth*0.44, display.contentHeight*0.52, font)
 	endingText.size = 350
	endingText:setFillColor(1, 0.185, 0.5)

	sceneGroup:insert(endingText)
	
	local StatusData = jsonParse("json/status.json")
    StatusData.stamina = StatusData.stamina - 1
    jsonSave("json/status.json", StatusData)

	local nation_timer = timer.performWithDelay(3000, function()
		composer.gotoScene("building2Fail")
	end)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	--[[


	timer.performWithDelay(3000, function()
	if (StatusData.buildingClearArray[2] == true) then
		composer.gotoScene("firstMap")
	else
		composer.gotoScene("building2Fail")
	end

	end)
	]]
	
	if phase == "will" then
		composer.removeScene("nation_winEnding")
		composer.removeScene("reset")
		composer.removeScene("setting")
		composer.removeScene("view1")

		-- Called when the scene is still off screen and is about to move on screen
	elseif phase == "did" then
		audio.play(lose, {channel = 4})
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
		composer.removeScene("nation_game")
		composer.removeScene("nation_ending")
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