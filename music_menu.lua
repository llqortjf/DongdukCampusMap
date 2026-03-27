-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newImage("image/UI/로딩창_배경.png", display.contentCenterX, display.contentCenterY)

	audio.play(musicGame_systemButton)
	
	local continue=display.newImage("image/UI/선택UI/겜중메뉴UI_계속하기.png", display.contentWidth*0.5, display.contentHeight*0.4)
	local quit=display.newImage("image/UI/선택UI/겜중메뉴UI_그만하기.png", display.contentWidth*0.5, display.contentHeight*0.6)

	local function tapContinue( event )
 		composer.hideOverlay("menu")
 		audio.play(musicGame_systemButton)
 		audio.resume(playBackgroundMusic)
 	end

 	local function tapQuit( event )
 		composer.removeScene("music")
		composer.removeScene("music1")
		composer.removeScene("music2")
		composer.removeScene("music3")
 		composer.hideOverlay("menu")
 		audio.play(musicGame_systemButton)
 		composer.gotoScene("firstMap")
 	end

	continue:addEventListener("tap", tapContinue)
 	quit:addEventListener("tap", tapQuit)

 	sceneGroup:insert(background)
 	sceneGroup:insert(continue)
 	sceneGroup:insert(quit)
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