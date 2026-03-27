-----------------------------------------------------------------------------------------
--
-- secondMap.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 지도 및 이동 변수 구현 (background, building, arrow, emptyPiece, piece, moveYes, moveNo)
------------------------------------------------------------------------------------------
	local background = display.newImage("image/동덕지도/해방 후 지도/동덕지도_해방배경.png")
	background.x, background.y = display.contentCenterX, display.contentCenterY
	
	building = {}

	for i = 1, 9 do 
		building[i] = {}
	end

	building[1][4] = display.newImage("image/동덕지도/해방 후 지도/해방_백주년.png", display.contentCenterX/3, display.contentCenterY + 180)
	building[2][4] = display.newImage("image/동덕지도/해방 후 지도/해방_숭인관.png", display.contentCenterX + 320, display.contentCenterY/4 - 20)
	building[3][4] = display.newImage("image/동덕지도/해방 후 지도/해방_약학관.png", display.contentCenterX - 250, display.contentCenterY + 40)
	building[4][4] = display.newImage("image/동덕지도/해방 후 지도/해방_예지관.png", display.contentCenterX*2 - 180, display.contentCenterY + 90)
	building[5][4] = display.newImage("image/동덕지도/해방 후 지도/해방_음악관.png", display.contentCenterX + 360, display.contentCenterY/2 + 20)
	building[6][4] = display.newImage("image/동덕지도/해방 후 지도/해방_인문관.png", display.contentCenterX - 140, display.contentCenterY/4)
	building[7][4] = display.newImage("image/동덕지도/해방 후 지도/해방_춘강학술정보관.png", display.contentCenterX - 40, display.contentCenterY/2 + 55)
	building[8][4] = display.newImage("image/동덕지도/해방 후 지도/해방_대학원.png", display.contentCenterX/2 + 140, display.contentCenterY/2 + 100)
	building[9][4] = display.newImage("image/동덕지도/해방 후 지도/해방_본관.png", display.contentCenterX + 25, display.contentCenterY - 20)
	
	building[1][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_백주년클릭.png", display.contentCenterX/3 - 8.5, display.contentCenterY + 183)
	building[2][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_숭인관클릭.png", display.contentCenterX + 320, display.contentCenterY/4 - 20)
	building[3][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_약학관클릭.png", display.contentCenterX - 250, display.contentCenterY + 40)
	building[4][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_예지관클릭.png", display.contentCenterX*2 - 180, display.contentCenterY + 90)
	building[5][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_음악관클릭.png", display.contentCenterX + 360, display.contentCenterY/2 + 20)
	building[6][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_인문관클릭.png", display.contentCenterX - 140, display.contentCenterY/4)
	building[7][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_춘강학술정보관클릭.png", display.contentCenterX - 40, display.contentCenterY/2 + 55)
	building[8][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_대학원클릭.png", display.contentCenterX/2 + 140, display.contentCenterY/2 + 100)
	building[9][5] = display.newImage("image/동덕지도/건물(클릭)/솜솜_본관클릭.png", display.contentCenterX + 25, display.contentCenterY - 20)

	for i = 1, 9 do
		building[i][5].alpha = 0
	end

	arrow = {}
	for i = 1, 9 do  arrow[i] = display.newImage("image/동덕지도/지도화살표.png") end

	arrow[1].x, arrow[1].y = building[1][4].x - 20, building[1][4].y - 100
	arrow[2].x, arrow[2].y = building[2][4].x - 20, building[2][4].y - 80
	arrow[3].x, arrow[3].y = building[3][4].x - 10, building[3][4].y - 100
	arrow[4].x, arrow[4].y = building[4][4].x + 30, building[4][4].y - 120
	arrow[5].x, arrow[5].y = building[5][4].x - 35, building[5][4].y - 80
	arrow[6].x, arrow[6].y = building[6][4].x - 15, building[6][4].y - 105
	arrow[7].x, arrow[7].y = building[7][4].x + 10, building[7][4].y - 65
	arrow[8].x, arrow[8].y = building[8][4].x + 10, building[8][4].y - 60
	arrow[9].x, arrow[9].y = building[9][4].x - 5, building[9][4].y - 100

	building[11] = display.newImage("image/동덕지도/해방 후 지도/해방_목화관.png", display.contentCenterX*2 - 240, display.contentCenterY/2 - 80)
	building[12] = display.newImage("image/동덕지도/해방 후 지도/해방_운동장.png", display.contentCenterX + 50, display.contentCenterY + 350)
	building[13] = display.newImage("image/동덕지도/해방 후 지도/해방_인덕관.png", display.contentCenterX/3, display.contentCenterY - 100) 
	building[14] = display.newImage("image/동덕지도/해방 후 지도/해방_학생관.png", display.contentCenterX + 550, display.contentCenterY + 180)
	


	local emptyPiece = display.newImage("image/동덕지도/조각_회색.png", display.contentCenterX + 500, display.contentCenterY + 450)
	
	local piece = {}
	for i = 1, 7 do 
		piece[i] = display.newImage("image/동덕지도/조각_색깔.png")
		piece[i].x, piece[i].y = display.contentCenterX + 18 + 121*i, display.contentCenterY + 445
		piece[i].alpha = 0
	end
	
	local secondMapX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentWidth*0.97, display.contentHeight*0.05)

	
------------------------------------------------------------------------------------------
-- ↑ 지도 및 이동 변수 구현 (background, building, arrow, emptyPiece, piece, moveYes, moveNo)


-- ↓ 건물 터치 & 이동 함수 구현 () ---------------------------------------------------------
------------------------------------------------------------------------------------------
	touchFlag = {}
	for i = 1, 9 do touchFlag[i] = false end

	openFlag = {}
	for i = 1, 9 do openFlag[i] = false end

 	local function tapBuilding1_4(event) tapBuilding_4(1) end
 	local function tapBuilding2_4(event) tapBuilding_4(2) end
 	local function tapBuilding3_4(event) tapBuilding_4(3) end
 	local function tapBuilding4_4(event) tapBuilding_4(4) end
 	local function tapBuilding5_4(event) tapBuilding_4(5) end
 	local function tapBuilding6_4(event) tapBuilding_4(6) end
 	local function tapBuilding7_4(event) tapBuilding_4(7) end
 	local function tapBuilding8_4(event) tapBuilding_4(8) end
 	local function tapBuilding9_4(event) tapBuilding_4(9) end

 	local function tapBuilding1_5(event) tapBuilding_5(1) end
 	local function tapBuilding2_5(event) tapBuilding_5(2) end
 	local function tapBuilding3_5(event) tapBuilding_5(3) end
 	local function tapBuilding4_5(event) tapBuilding_5(4) end
 	local function tapBuilding5_5(event) tapBuilding_5(5) end
 	local function tapBuilding6_5(event) tapBuilding_5(6) end
 	local function tapBuilding7_5(event) tapBuilding_5(7) end
 	local function tapBuilding8_5(event) tapBuilding_5(8) end
 	local function tapBuilding9_5(event) tapBuilding_5(9) end

 	function tapBuilding_4(i)
 		print(i)
 		print("tapBuilding_4")
		building[i][4].alpha = 0
 		building[i][5].alpha = 1
 		arrow[i].alpha = 0

		timer.performWithDelay(1500, function()
			if(touchFlag[i] == false) then
				building[i][4].alpha = 1
				building[i][5].alpha = 0
				arrow[i].alpha = 1
			else
				touchFlag[i] = false
 			end
 		end)
 	end

 	function tapBuilding_5(i)
 		print("tapBuilding_5")
 		touchFlag[i] = true
 		composer.setVariable("num", i)
 		print(num, num)
	 	composer.showOverlay('moveClear', {isModal = true, effect = "fade", time = 300})
 	end

 	local function tapSecondMapX(event)
	 	composer.gotoScene('mainScene')
 	end
 	secondMapX:addEventListener("tap", tapSecondMapX)

	building[1][4]:addEventListener("tap", tapBuilding1_4)
	building[2][4]:addEventListener("tap", tapBuilding2_4)
	building[3][4]:addEventListener("tap", tapBuilding3_4)
	building[4][4]:addEventListener("tap", tapBuilding4_4)
	building[5][4]:addEventListener("tap", tapBuilding5_4)
	building[6][4]:addEventListener("tap", tapBuilding6_4)
	building[7][4]:addEventListener("tap", tapBuilding7_4)
	building[8][4]:addEventListener("tap", tapBuilding8_4)
	building[9][4]:addEventListener("tap", tapBuilding9_4)
	building[1][5]:addEventListener("tap", tapBuilding1_5)
	building[2][5]:addEventListener("tap", tapBuilding2_5)
	building[3][5]:addEventListener("tap", tapBuilding3_5)
	building[4][5]:addEventListener("tap", tapBuilding4_5)
	building[5][5]:addEventListener("tap", tapBuilding5_5)
	building[6][5]:addEventListener("tap", tapBuilding6_5)
	building[7][5]:addEventListener("tap", tapBuilding7_5)
	building[8][5]:addEventListener("tap", tapBuilding8_5)
	building[9][5]:addEventListener("tap", tapBuilding9_5)

------------------------------------------------------------------------------------------
-- ↑ 건물 터치 & 이동 함수 구현 () ---------------------------------------------------------


-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(background)

	for i = 4, 5 do
		for j = 1, 9 do
			sceneGroup:insert(building[j][i])
		end
	end

	for i = 11, 14 do
		sceneGroup:insert(building[i])
	end

	sceneGroup:insert(emptyPiece)
	for i = 1, 7 do
		sceneGroup:insert(piece[i])
	end

	for i = 1, 9 do
		sceneGroup:insert(arrow[i])
	end

	sceneGroup:insert(secondMapX)
------------------------------------------------------------------------------------------
-- ↑ 씬 정리 ------------------------------------------------------------------------------
end


function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	local StatusData = jsonParse("json/status.json")
	local piece = {}
	for i = 1, 7 do
		piece[i] = display.newImage("image/동덕지도/조각_색깔.png")
		piece[i].x, piece[i].y = display.contentWidth * 0.508 + i * 121.5, display.contentHeight * 0.91
		piece[i].alpha = 0
		sceneGroup:insert(piece[i])
	end

	local count = 0
	for i = 1, 7 do
		if (StatusData.buildingClearArray[i] == true) then
			count = count + 1
			for j = 1, 3 do
				building[i][j].alpha = 0
				building[i][4].alpha = 1
			end
		end
	end

	for i = 1, count do
		piece[i].alpha = 1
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