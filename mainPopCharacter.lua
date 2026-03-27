-----------------------------------------------------------------------------------------
--
-- mainPopCharacter.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local characterBox = display.newImage("image/UI/메인UI/도감_팝업창.png", display.contentCenterX, display.contentCenterY)

	local character_main = {}
	character_main[1] = display.newImage("image/UI/메인UI/도감아이콘_주인공.png", display.contentWidth*0.3, display.contentCenterY - 90)
	character_main[2] = display.newImage("image/UI/메인UI/도감아이콘_덤보.png", display.contentWidth*0.43 + 6, display.contentCenterY - 90)
	character_main[3] = display.newImage("image/UI/메인UI/도감아이콘_보리.png", display.contentWidth*0.57 - 6, display.contentCenterY - 90)
	--character_main[4] = display.newImage("image/UI/인벤토리_아이템/아이콘_지도.png", display.contentWidth*0.71 + 10, display.contentCenterY)

	local characterBoxX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentWidth*0.8 - 97, display.contentCenterY/2 - 33)

	for i = 1, 3 do
		character_main[i].name = i
	end

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapCharacterInfo( event )
		composer.setVariable("tapCharacterNum", event.target.name)
 		composer.showOverlay("mainPopCharacterInfo", {isModel = true, effect = "fade", time = 150})
 	end

	for i = 1, 3 do
		character_main[i]:addEventListener("tap", tapCharacterInfo)
	end

	local function tapCharacterBoxX( event )
 		composer.hideOverlay("mainPopCharacter", {effect = "fade"})
 	end

	characterBoxX:addEventListener("tap", tapCharacterBoxX)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(characterBox)
	for i = 1, 3 do
		sceneGroup:insert(character_main[i])
	end
	sceneGroup:insert(characterBoxX)
	
------------------------------------------------------------------------------------------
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
