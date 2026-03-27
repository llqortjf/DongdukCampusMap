-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local systemPanel = require("systemPanel_ms")
playBackgroundMusic = audio.play( musicGame_bgMusic, {loops = -1})

function scene:create( event )
	local sceneGroup = self.view

	------- 배경화면 -------
	local bg = display.newImage("image/UI/음악 게임 UI/음악게임_배경2.png")
	bg.x, bg.y = display.contentCenterX, display.contentCenterY

	local text1 = "MISSION : 정기 합주\n\n총체적이고 고도의 균형을 요하는 음악예술!\n악보를 보고 움직이는 음표를 제자리에 맞추어 악기를 연주해 보자.\n\n"
	local text2 = "창을 닫는 순간부터 시작!\n\n( 총 3문제 / 도전기회 5회 )\n"
	systemPanel(text1..text2)

	sceneGroup:insert(bg)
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