-----------------------------------------------------------------------------------------
--
-- mainPopCharacterInfo.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local characterNum = composer.getVariable("tapCharacterNum")


	local characterInfoBox = display.newImage("image/UI/인벤토리_아이템/아이템 박스.png", display.contentCenterX, display.contentCenterY)
	local characterInfoBoxX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentWidth*0.8 - 60, display.contentCenterY/2 - 22)
		
-- json  -------------------------------------------------
	local Data = jsonParse("json/characterInfo.json")

	if (Data) then
		print(Data[1].characterName)
		print(Data[1].characterInfoContent)	
		print(Data[1].characterImge)
	end

	local characterInfo = display.newGroup()

	local StatusData = jsonParse("json/status.json")
	if (Data[characterNum].characterName == "@@") then
		characterName = display.newText(characterInfo, StatusData.userName, display.contentCenterX + 50, display.contentCenterY - 150, font , 100)
	else
		characterName = display.newText(characterInfo, Data[characterNum].characterName , display.contentCenterX, display.contentCenterY - 150, font , 100)
	end

		characterName:setFillColor(1, 0.185, 0.5)
	characterName.align = "left"

	characterInfoContent = display.newText(characterInfo, Data[characterNum].characterInfoContent, display.contentCenterX + 230, display.contentCenterY + 100, font , 80)
	characterInfoContent:setFillColor(1, 0.753, 0.85)
	characterInfoContent.align = "left"

	characterImage = display.newImageRect(characterInfo, Data[characterNum].characterImage, 328, 500)
	characterImage.x, characterImage.y = display.contentCenterX/3*2 - 10, display.contentCenterY + 42

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapCharacterInfoBoxX( event )
	 	composer.hideOverlay("mainPopCharacterInfo", {effect = "fade"})
	 end

	characterInfoBoxX:addEventListener("tap", tapCharacterInfoBoxX)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
sceneGroup:insert(characterInfoBox)
sceneGroup:insert(characterInfoBoxX)
sceneGroup:insert(characterInfo)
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
