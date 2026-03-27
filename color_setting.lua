-----------------------------------------------------------------------------------------
--
-- setting.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()


function scene:create( event )
	local sceneGroup = self.view
	
 	local background = display.newImageRect("image/UI/로딩창_배경.png", display.contentWidth, display.contentHeight)
 	background.x, background.y = display.contentWidth/2, display.contentHeight/2
	sceneGroup:insert(background)

    local go = display.newImage("image/UI/선택UI/겜중메뉴UI_계속하기.png")
    go.x, go.y = display.contentWidth*0.5, display.contentHeight*0.4
    sceneGroup:insert(go)

    local stop = display.newImage("image/UI/선택UI/겜중메뉴UI_그만하기.png")
    stop.x, stop.y = display.contentWidth*0.5, display.contentHeight*0.6
    sceneGroup:insert(stop)
	local menu = audio.loadSound("BGM/시스템_버튼클릭.wav")
-- 25, 37, 31, 38
 	function go:tap( event )
		local color_timeAttack = composer.getVariable("color_timeAttack")
		timer.resume(color_timeAttack)
		audio.resume(sound)
		audio.play(menu, {channel = 4})
 		composer.hideOverlay("color_setting")
 	end
 	go:addEventListener("tap", go)

	function stop:tap( event )
		audio.play(menu, {channel = 4})
		composer.gotoScene("firstMap")
	end
	stop:addEventListener("tap", stop)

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