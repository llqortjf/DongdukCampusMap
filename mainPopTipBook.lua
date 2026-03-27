-----------------------------------------------------------------------------------------
--
-- mainPopTipBook.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local tipBookBox = display.newImage("image/UI/로딩창_배경.png", display.contentCenterX, display.contentCenterY)

	local tipBookX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentWidth*0.97, display.contentHeight*0.05)

-- json  -------------------------------------------------
	local Data = jsonParse("json/tip.json")

	if (Data) then
		print(Data[1].tipNo)
		print(Data[1].tipContent)	
	end

	local tipInfo1 = ""
	local cnt = -1
	for i = 1, 12 do
		if(showTipNumber_main[i] == true) then
			tipNo = Data[i].tipNo
			tipContent = Data[i].tipContent
			cnt = cnt + 1
			tipInfo1 = tipInfo1.."\n"..tipNo.."  "..tipContent
		end
	end

	tipInfo2 = display.newText(tipInfo1, display.contentCenterX, display.contentCenterY - 40, font , 77)
	tipInfo2:setFillColor(0)
	--(1, 0.185, 0.5)
-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapTipBookX( event )
 		composer.hideOverlay("mainPopTipBook", {effect = "fade"})
 	end

	tipBookX:addEventListener("tap", tapTipBookX)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(tipBookBox)
	sceneGroup:insert(tipBookX)
	sceneGroup:insert(tipInfo2)
------------------------------------------------------------------------------------------
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	local StatusData = jsonParse("json/status.json")


	
	local tipGainTexts = {}
	for i = 1, 12 do

		tipGainTexts[i] = display.newText(i .. "번 팁을 얻어보세요", display.contentWidth * 0.5, display.contentHeight * 0.02 + i * 80, font)
		tipGainTexts[i].size = 50
		tipGainTexts[i].align = "left"
		if (StatusData.tipGainArray[i] == true) then
			local TipData = jsonParse("json/tip.json")
			tipGainTexts[i].text = TipData[i].tipNo .. " " .. TipData[i].tipContent
		end
		sceneGroup:insert(tipGainTexts[i])
	end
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
