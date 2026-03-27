-----------------------------------------------------------------------------------------
--
-- ㅡmapLoading.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local background = display.newImage("image/UI/로딩창_배경.png", display.contentCenterX, display.contentCenterY)
	local building = display.newImage("image/동덕지도/건물(이름없음)/솜솜_본관.png", display.contentCenterX, display.contentCenterY - 100)

	local footprint = {}
	for i = 1, 6 do
		footprint[i] = display.newImage("image/UI/로딩_발자국/로딩창_발자국"..i..".png", display.contentCenterX, display.contentCenterY + 100)
 		footprint[i].alpha = 0
 	end


 -- json  -------------------------------------------------
	local Data = jsonParse("json/tip.json")

	if (Data) then
		print(Data[1].tipNo)
		print(Data[1].tipContent)	
	end

	local showTipNo = math.random(1, 12)
	showTipNumber_main[showTipNo] = true
	
	local tipInfo = display.newGroup()

	tipNo = display.newText(tipInfo, Data[showTipNo].tipNo , display.contentCenterX, display.contentCenterY + 330, font , 100)
	tipNo:setFillColor(1, 0.185, 0.5)
	tipNo.align = "left"

	if(showTipNo == 12) then
		tipNo.y = display.contentCenterY + 300
	end

	tipContent = display.newText(tipInfo, Data[showTipNo].tipContent, display.contentCenterX, display.contentCenterY + 450, font , 80)
	tipContent:setFillColor(1, 0.185, 0.5)
	tipContent.align = "left"

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------

	local time = 0
 	local go = 12

 	 local function counter( event )
 	 	go = go - 1
 		time = (time + 1) % 6
 		if(time == 0) then
 			time = 6
 		end
 		for i = 1, 6 do
 			footprint[i].alpha = 0
 		end
 		footprint[time].alpha = 1
 		if(go == -1) then
 			print("go")
 			composer.gotoScene("firstMap")
 		end
 	end

 	timer.performWithDelay(350, counter, 13)

 -- ↓ 씬 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
 	sceneGroup:insert(background)
 	sceneGroup:insert(building)
 	sceneGroup:insert(tipNo)
 	sceneGroup:insert(tipContent)

 	for i = 1, 6 do
 		sceneGroup:insert(footprint[i])
 	end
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
		audio.play(walkSound)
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
		composer.removeScene("mapLoading")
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
