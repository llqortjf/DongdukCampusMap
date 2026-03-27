-----------------------------------------------------------------------------------------
--
-- library.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local systemPanel = require("systemPanel_lb")
playBackgroundMusic = audio.play( library_bgMusic, {loops = -1})

function scene:create( event )
	local sceneGroup = self.view

	------- 배경화면 -------
	local bg = display.newImage("image/UI/춘강 게임 UI/춘강게임_배경.png")
	bg.x, bg.y = display.contentCenterX, display.contentCenterY

	local text1 = "MISSION : 반납도서 정리\n\n서적들을 효율적으로 관리하기 위한 청구기호.\n눈 크게뜨고 청구기호 분류에 따라 반납된 도서들을 정리해보자.\n책을 깨끗하게 관리하는 것은 필수!\n\n"
	local text2 = "창을 닫는 순간부터 시작!\n\n( 제한시간 90초 / 청소 및 정리 전부 완료 필수 ) "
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