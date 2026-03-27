-----------------------------------------------------------------------------------------
--
-- computerScience0.lua
--
-----------------------------------------------------------------------------------------
local systemPanel_cs = require("systemPanel_cs")
local composer = require( "composer" )
local scene = composer.newScene()
playBackgroundMusic = audio.play( backgroundMusic, {loops = -1})

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newImage("image/UI/컴과 게임 UI/컴과 설명창 배경.png", display.contentCenterX, display.contentCenterY)
	
	--local text1 = "MISSION : 스크래치 2.0\n\n블럭을 조합해 명령을 수행하는 스크래치!\n제시된 블럭들을 잘 활용하여 문제를 해결해보자.\n"
	local text2 = "\n(제한시간 60초 / 총 3문제)"

	local timer = timer.performWithDelay(10, function()
		--systemPanel_cs(text1..text2)
		systemPanel_cs("MISSION : 스크래치 2.0\n\n블럭을 조합해 명령을 수행하는 스크래치!\n제시된 블럭들을 잘 활용하여 문제를 해결해보자.\n\n(제한시간 60초 / 총 3문제)")
	end)
	--print(text1..text2.."cs0")

 	sceneGroup:insert(background)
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