-----------------------------------------------------------------------------------------
--
-- scriptMenu.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newImage("image/UI/로딩창_배경.png", display.contentCenterX, display.contentCenterY)

	local continue = display.newImage("image/UI/선택UI/선택UI_이어하기.png", display.contentWidth*0.5, display.contentHeight*0.5)
	--local goMap = display.newImage("image/UI/선택UI/선택UI_지도로 돌아가기.png", display.contentWidth*0.5, display.contentHeight*0.6)


	local function tapContinue( event )
		local scriptMenuIndex = composer.getVariable("scriptMenuIndex")
		scriptGroup.alpha = 1
		scriptUIGroup.alpha = 1
		scriptSkipGroup.alpha = 1
		scriptMoveGroup.alpha = 1
		nextButton.alpha = 1
		previousButton.alpha = 1
 		composer.hideOverlay("scriptMenu")
 		--nextScript("building6Start", scriptMenuIndex, false)
 	end


 	local function tapGoMap( event )
 		--여기에 인덱스랑 이런저런 초기화?? 필요할듯해요!!
 		composer.hideOverlay("scriptMenu")
 		composer.hideOverlay("scriptMoveBtn")

		-- 씬 삭제
		composer.removeScene("building4Start")
		print("씬삭제")

 		nextScript ( scriptName, scriptIndex, isSkip )
 		composer.gotoScene("firstMap")
 	end

 	continue:addEventListener("tap", tapContinue)
 	--goMap:addEventListener("tap", tapGoMap)



 	sceneGroup:insert(background)
 	sceneGroup:insert(continue)
 	--sceneGroup:insert(goMap)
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

 		composer.showOverlay("scriptMoveBtn")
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