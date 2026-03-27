-----------------------------------------------------------------------------------------
--
-- mainScene.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")
local systemPanel = require("systemPanel")

function scene:create( event )
	local sceneGroup = self.view
-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local background = display.newImage("image/UI/메인 배경.png", display.contentCenterX, display.contentCenterY)

	local characterInfo = display.newImage("image/UI/메인UI/메인UI_도감.png", display.contentWidth*0.7, display.contentHeight*0.11)
	local itemBag = display.newImage("image/UI/메인UI/메인UI_가방.png", display.contentWidth*0.8, display.contentHeight*0.11)
	local mainMenu = display.newImage("image/UI/메인UI/메인UI_메뉴.png", display.contentWidth*0.9, display.contentHeight*0.11)

	local emptyHeartBar = display.newImage("image/UI/메인UI/메인_배터리배경.png", display.contentWidth * 0.1, display.contentHeight * 0.08)
	local emptyPiece = display.newImage("image/동덕지도/조각_회색.png", display.contentCenterX + 500, display.contentCenterY + 450)

	local heart = {}
	heart[1] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png", display.contentWidth*0.07 - 3, display.contentHeight*0.08 + 3)
	heart[2] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png", display.contentWidth*0.11 - 1, display.contentHeight*0.08 + 3)
	heart[3] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png", display.contentWidth*0.15 + 1, display.contentHeight*0.08 + 3)
	heart[4] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png", display.contentWidth*0.15 + 1, display.contentHeight*0.08 + 3)

	local goSchoolBtn = display.newImage("image/UI/메인UI/메인UI_학교탐험버튼.png", display.contentWidth*0.2 - 20, display.contentHeight*0.85)

	--local mainCharacter = display.newImageRect("image/캐릭터전신/주인공 SD 전신_기본.png", 656, 1000)
	--mainCharacter.x, mainCharacter.y = display.contentCenterX - 50, display.contentCenterY + 30

-- ↓ 함수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
 	local function tapCharacterInfo( event )
 		composer.showOverlay("mainPopCharacter", {isModel = true, effect = "fade", time = 150})
 	end
	characterInfo:addEventListener("tap", tapCharacterInfo)

	local function tapTipItemBag( event )
		local overlayScene_main = composer.getSceneName( "overlay" )
		if(overlayScene_main == "mainPopItemBag") then
 			composer.hideOverlay("mainPopItemBag", {effect = "fade"})
 		else
 			composer.showOverlay("mainPopItemBag", {isModel = true, effect = "fade" , time =150})
 		end
 	end
	itemBag:addEventListener("tap", tapTipItemBag)

	local function tapMainMenuBox( event )
 		composer.showOverlay("mainPopMenu", {isModel = true, effect = "fade", time = 150})
 	end
	mainMenu:addEventListener("tap", tapMainMenuBox)

	local function tapGoSchoolBtn( event )
 		composer.gotoScene("mapLoading")
 	end
	goSchoolBtn:addEventListener("tap", tapGoSchoolBtn)
 -- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
 	sceneGroup:insert(background)
 	--sceneGroup:insert(mainCharacter)
 	sceneGroup:insert(characterInfo)
 	sceneGroup:insert(itemBag)
 	sceneGroup:insert(mainMenu)
 	sceneGroup:insert(emptyPiece)
 	--emptyPiece.alpha = 0
	sceneGroup:insert(emptyHeartBar)
	for i = 1, 4 do
		sceneGroup:insert(heart[i])
		heart[i].alpha = 0
	end
 	sceneGroup:insert(goSchoolBtn)
------------------------------------------------------------------------------------------
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	local StatusData = jsonParse("json/status.json")
		print(StatusData)
	local heart = {}
	for i = 1, 4 do
		heart[i] = display.newImage( "image/UI/메인UI/메인_배터리칸.png")
		heart[i].x, heart[i].y = display.contentWidth * 0.013 + i * 60, display.contentHeight * 0.0815
		heart[i].alpha = 0
	end
	if (StatusData.stamina < 1) then
		composer.gotoScene("endingBad")
	end

	for i = 1, 4 do
		sceneGroup:insert(heart[i])
		heart[i].alpha = 0
	end

	for i = 1, StatusData.stamina do
		heart[i].alpha = 1
	end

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
			print("클리어")
		end
		print("미클리어")
	end

	for i = 1, count do
		piece[i].alpha = 1
	end
--[[
	if (count == 7) then
		composer.gotoScene("building9")
	end
	]]

	local PortraitData = jsonParse("json/chracterPortrait.json")
	local portraitRandom = math.random(1, 6)

	local mainCharacter2 = display.newImageRect(PortraitData[portraitRandom].portrait, 656, 1000)
	mainCharacter2.x, mainCharacter2.y = display.contentCenterX - 50, display.contentCenterY + 30	mainCharacter2.alpha = 1
	sceneGroup:insert(mainCharacter2)

	function mainCharacterTap (event)
		-- if(composer.getSceneName("overlay") == "mainPopMenu"
		-- 	or composer.getSceneName("overlay") == "mainPopCharacter"
		-- 	or composer.getSceneName("overlay") == "mainPopCharacterInfo") then
		if(composer.getSceneName("overlay") ~= nil
			and composer.getSceneName("overlay") ~= "mainPopItemBag") then
			print("켜져있음")
		else
		    transition.scaleTo( mainCharacter2, {xScale = 1.05, yScale = 1.05, time = 100})
		    transition.scaleTo( mainCharacter2, {delay = 100, xScale = 1, yScale = 1, time = 200})
			local changeRandom = math.random(1, 100)
		    if (changeRandom < 90) then
				local tmpRandom = math.random(1, 6)
				mainCharacter2.fill = {
					type = "image",
					filename = PortraitData[tmpRandom].portrait
				}
			end
		end
    end
	mainCharacter2:addEventListener("tap", mainCharacterTap)

	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen

	elseif phase == "did" then
		-- Called when the scene is now on screen
		local count = 0
	for i = 1, 7 do
		if (StatusData.buildingClearArray[i] == true) then
			count = count + 1
			print("클리어")
		end
		print("미클리어")
	end

	for i = 1, count do
		piece[i].alpha = 1
	end
		-- 
		for i = 1, StatusData.stamina do
			heart[i].alpha = 1
		end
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
		composer.removeScene("buildingLoading")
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
