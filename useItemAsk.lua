-----------------------------------------------------------------------------------------
--
-- useItemAsk.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local itemNameForUse = composer.getVariable("itemNameForUse")

	local useItemAskBox = display.newImage("image/UI/선택UI_박스.png", display.contentCenterX, display.contentCenterY)
	
	local useItemAskText2 = "을 사용하시겠습니까?"
	local useItemAskText = display.newText(itemNameForUse..useItemAskText2, display.contentCenterX, display.contentCenterY - 100, font, 80)
	useItemAskText:setFillColor(1, 0.185, 0.5)

	useItemYes = display.newImage("image/UI/선택UI_예.png", display.contentCenterX - 165, display.contentCenterY)
	useItemNo = display.newImage("image/UI/선택UI_아니오.png", display.contentCenterX + 165, display.contentCenterY)

	local itemNameForJson
	if (itemNameForUse == "커피") then
		itemNameForJson = "coffee"
	elseif (itemNameForUse == "아이스티") then
		itemNameForJson = "iceTea"
	elseif (itemNameForUse == "솜리톨") then
		itemNameForJson = "xylitol"
	end

	function useItemY(i)
		local StatusData = jsonParse("json/status.json")
		local ItemData = jsonParse("json/staminaItemAmount.json")


		if (itemNameForUse == "커피") then
			if (ItemData.coffee < 1) then
				print("없음")
				return
			else
				if (StatusData.stamina == 3) then
					print("체력이 가득 차서 아이템을 사용할 수 없다.")
				else
					print("아이템 사용, 체력 +1")
					StatusData.stamina = StatusData.stamina + 1
					jsonSave("json/status.json", StatusData)
					ItemData.coffee = ItemData.coffee - 1
					jsonSave("json/staminaItemAmount.json", ItemData)
					timer.performWithDelay(1, function()
						composer.hideOverlay("useItemAsk")
					end)
				end
			end
		elseif (itemNameForUse == "아이스티") then
			if (ItemData.iceTea < 1) then
				print("없음")
				return
			else
				print("아이템 사용, 체력 +1")
				StatusData.stamina = StatusData.stamina + 1
				jsonSave("json/status.json", StatusData)
				ItemData.coffee = ItemData.coffee - 1
				jsonSave("json/staminaItemAmount.json", ItemData)
				timer.performWithDelay(1, function()
					composer.hideOverlay("useItemAsk")
				end)
			end
		elseif (itemNameForUse == "솜리톨") then
			if (ItemData.xylitol < 1) then
				print("없음")
				return
			else
				print("아이템 사용, 체력 +1")
				StatusData.stamina = StatusData.stamina + 1
				jsonSave("json/status.json", StatusData)
				ItemData.coffee = ItemData.coffee - 1
				jsonSave("json/staminaItemAmount.json", ItemData)
				timer.performWithDelay(1, function()
					composer.hideOverlay("useItemAsk")
				end)
			end
		end

		
		
	end

	function useItemN(i)
 		print("아이템 미사용, 체력 유지")
 		timer.performWithDelay(1, function()
 			composer.hideOverlay("useItemAsk")
 		end)
 	end

	useItemYes:addEventListener("tap", useItemY)
 	useItemNo:addEventListener("tap", useItemN)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(useItemAskBox)
	sceneGroup:insert(useItemAskText)

	sceneGroup:insert(useItemYes)
	sceneGroup:insert(useItemNo)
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
