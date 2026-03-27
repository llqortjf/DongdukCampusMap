-----------------------------------------------------------------------------------------
--
-- mainPopItemBag.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local itemBagBox = display.newImage("image/UI/인벤토리_아이템/가방펼침.png", display.contentWidth * 0.8, display.contentHeight/2)

	local itemBag = {}
	itemBag[1] = display.newImage("image/UI/인벤토리_아이템/아이콘_학생증.png", display.contentWidth*0.71 + 10, display.contentCenterY/2 + 110)
	itemBag[2] = display.newImage("image/UI/인벤토리_아이템/아이콘_마이쮸.png", display.contentWidth*0.8 - 5, display.contentCenterY/2 + 110)
	itemBag[3] = display.newImage("image/UI/인벤토리_아이템/아이콘_커피.png", display.contentWidth*0.88 + 2, display.contentCenterY/2 + 110)
	itemBag[4] = display.newImage("image/UI/인벤토리_아이템/아이콘_지도.png", display.contentWidth*0.71 + 10, display.contentCenterY)
	itemBag[5] = display.newImage("image/UI/인벤토리_아이템/아이콘_자일리톨.png", display.contentWidth*0.8 - 5, display.contentCenterY)
	itemBag[6] = display.newImage("image/UI/인벤토리_아이템/아이콘_아이스티.png", display.contentWidth*0.88 + 2, display.contentCenterY)
	itemBag[7] = display.newImage("image/UI/인벤토리_아이템/아이콘_팁.png", display.contentWidth*0.71 + 10, display.contentCenterY + 160)

	for i = 1, 7 do
		itemBag[i].name = i
	end

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapItem( event )
		composer.setVariable("tapItemNum", event.target.name)
 		composer.showOverlay("mainPopItemInfo", {isModel = true, effect = "fade", time = 150})
 	end

	for i = 1, 7 do
		itemBag[i]:addEventListener("tap", tapItem)
	end
	--tipBookX:addEventListener("tap", tapTipBookX)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(itemBagBox)
	for i = 1, 7 do
		sceneGroup:insert(itemBag[i])
	end
	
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
