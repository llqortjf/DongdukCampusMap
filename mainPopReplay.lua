-----------------------------------------------------------------------------------------
--
-- mainPopReplay.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view
	local phase = event.phase
    local StatusData = jsonParse("json/status.json")

-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local mainPopReplayBox = display.newImage( "image/UI/선택UI/선택UI_박스.png", display.contentCenterX, display.contentCenterY)

	local mainPopReplayText = display.newText( "처음부터 하시겠습니까?", display.contentCenterX, display.contentCenterY - 100, font, 100)
	mainPopReplayText:setFillColor(1, 0.185, 0.5)

    local mainReplayYes = display.newImage("image/UI/선택UI/선택UI_예.png", display.contentCenterX - 180, display.contentCenterY + 40)
    local mainReplayNo = display.newImage("image/UI/선택UI/선택UI_아니오.png", display.contentCenterX + 180, display.contentCenterY + 40)

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
    local function tapMainReplayY( event )
 		timer.performWithDelay(1, function()
 			--처음부터 하는 코드 작성!
 			StatusData.tutorialClear = false
            composer.gotoScene("startScreen")
 		end)
 	end
	mainReplayYes:addEventListener("tap", tapMainReplayY)

	local function tapMainReplayN( event )
 		timer.performWithDelay(1, function()
 			composer.hideOverlay("mainPopMenu")
 		end)
 	end
	mainReplayNo:addEventListener("tap", tapMainReplayN)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
    sceneGroup:insert(mainPopReplayBox)
    sceneGroup:insert(mainPopReplayText)
    sceneGroup:insert(mainReplayYes)
    sceneGroup:insert(mainReplayNo)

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
