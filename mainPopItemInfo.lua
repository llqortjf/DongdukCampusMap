-----------------------------------------------------------------------------------------
--
-- mainPopItemInfo.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local itemNum = composer.getVariable("tapItemNum")

	local itemInfoBox = display.newImage("image/UI/인벤토리_아이템/아이템 박스.png", display.contentCenterX, display.contentCenterY)
	local itemInfoBoxX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentWidth*0.8 - 60, display.contentCenterY/2 - 22)
	
	local useItem = display.newImage("image/UI/인벤토리_아이템/아이템_사용하기.png", display.contentWidth*0.7 + 30, display.contentHeight*0.7 + 50)

	local StatusData = jsonParse("json/status.json")
	local schoolIdName = display.newText(StatusData.userName, display.contentWidth * 0.325, display.contentHeight * 0.6, font)
	schoolIdName:setFillColor(1, 0.185, 0.5)
	schoolIdName.align = "center"
	schoolIdName.size = 60
	schoolIdName.alpha = 0

	

	if(itemNum == 1 or itemNum == 2 or itemNum == 4 or itemNum == 7) then
		useItem.alpha = 0
	end
	if (itemNum == 1) then
		schoolIdName.alpha = 1	
	end
	if(itemNum == 7) then
		timer.performWithDelay(3000, function()
			composer.showOverlay("mainPopTipBook")
		end)
	end

-- json  -------------------------------------------------
	local Data = jsonParse("json/itemInfo.json")

	if (Data) then
		print(Data[1].itemName)
		print(Data[1].itemInfoContent)	
		print(Data[1].itemImge)
	end

	local itemInfo = display.newGroup()

	itemName = display.newText(itemInfo, Data[itemNum].itemName , display.contentCenterX + 230, display.contentCenterY - 180, font , 100)
	itemName:setFillColor(1, 0.185, 0.5)
	itemName.align = "left"

	itemInfoContent = display.newText(itemInfo, Data[itemNum].itemInfoContent, display.contentCenterX + 230, display.contentCenterY + 50, font , 70)
	itemInfoContent:setFillColor(1, 0.753, 0.85)
	itemInfoContent.align = "left"

	itemImage = display.newImage(itemInfo, Data[itemNum].itemImage, display.contentCenterX/3*2 - 10, display.contentCenterY + 42)
	
	
	local ItemData = jsonParse("json/staminaItemAmount.json")
	itemAmount = display.newText(itemInfo, "개" , display.contentCenterX + 180, display.contentCenterY + 250, font , 100)
	itemAmount:setFillColor(1, 0.185, 0.5)
	itemAmount.align = "left"
	itemAmount.alpha = 0

	if (itemNum == 3) then
		itemAmount.text = ItemData.coffee .. "개"
		itemAmount.alpha = 1
	elseif (itemNum == 5) then
		itemAmount.text = ItemData.xylitol .. "개"
		itemAmount.alpha = 1
	elseif (itemNum == 6) then
		itemAmount.text = ItemData.jelly .. "개"
		itemAmount.alpha = 1
	end

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapItemInfoBoxX( event )
	 	composer.hideOverlay("mainPopItemInfo", {effect = "fade"})
	 end

	itemInfoBoxX:addEventListener("tap", tapItemInfoBoxX)

	local function tapUseItem( event )
		composer.setVariable("itemNameForUse", itemName.text)
	 	composer.showOverlay("useItemAsk", {effect = "fade", time = 150})
	 end

	useItem:addEventListener("tap", tapUseItem)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
sceneGroup:insert(itemInfoBox)
sceneGroup:insert(itemInfoBoxX)
sceneGroup:insert(itemInfo)
sceneGroup:insert(useItem)
sceneGroup:insert(schoolIdName)
sceneGroup:insert(itemAmount)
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
