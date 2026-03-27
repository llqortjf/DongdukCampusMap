-----------------------------------------------------------------------------------------
--
-- move.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local i = composer.getVariable("num")

	--local moveBox = display.newImage("image/UI/선택UI_박스.png", display.contentCenterX, display.contentCenterY + 385)
	local moveBox = display.newImage("image/UI/선택UI_박스.png", display.contentCenterX, display.contentCenterY)

	local moveText2 = "으로 들어가시겠습니까?"

	--local moveText = display.newText("", display.contentCenterX, display.contentCenterY + 285, font, 80)
	local moveText = display.newText(buildingText[i]..moveText2, display.contentCenterX, display.contentCenterY - 100, font, 80)
	moveText:setFillColor(0)

	local moveYes = {}
	local moveNo = {}

	--moveYes[i] = display.newImage("image/UI/선택UI_예.png", display.contentCenterX - 165, display.contentCenterY + 400)
	--moveNo[i] = display.newImage("image/UI/선택UI_아니오.png", display.contentCenterX + 165, display.contentCenterY + 400)
	moveYes = display.newImage("image/UI/선택UI_예.png", display.contentCenterX - 165, display.contentCenterY)
	moveNo = display.newImage("image/UI/선택UI_아니오.png", display.contentCenterX + 165, display.contentCenterY)


	function moveY(i)
 		openFlag[i] = true
		building[i][2].alpha = 0
 		building[i][3].alpha = 1
 		arrow[i].alpha = 1

 		composer.hideOverlay("move", {effect = "fade"})
		composer.gotoScene("buildingLoading")
		--composer.gotoScene("computerScience0")
	end

	function moveN(i)
 		if(openFlag[i] == false) then
			building[i][1].alpha = 1
 			building[i][2].alpha = 0
		else
			building[i][2].alpha = 0
			building[i][3].alpha = 1
		end
		arrow[i].alpha = 1

 		composer.hideOverlay("move", {effect = "fade"})
 	end

 	local function yes( event )
 		moveY(i)
 	end
 	local function no( event )
 		moveN(i)
 	end

	moveYes:addEventListener("tap", yes)
 	moveNo:addEventListener("tap", no)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(moveBox)
	sceneGroup:insert(moveText)

	sceneGroup:insert(moveYes)
	sceneGroup:insert(moveNo)
------------------------------------------------------------------------------------------
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	local whichScriptEnd composer.getVariable("scriptEnd", scriptName)
	composer.setVariable("scriptEnd", scriptName)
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
