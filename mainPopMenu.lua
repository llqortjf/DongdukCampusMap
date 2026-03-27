-----------------------------------------------------------------------------------------
--
-- mainPopMenu.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local mainMenuBox = display.newImage("image/UI/메인UI/메뉴박스.png", display.contentCenterX, display.contentCenterY)

	local mainMenuBoxX = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png", display.contentCenterX + 320, display.contentCenterY/2 + 110)

	local mainMenuBtn = display.newImage("image/UI/메인UI/선택_메뉴.png", display.contentCenterX - 265, display.contentCenterY - 260)
	local mainProdInfoBtn = display.newImage("image/UI/메인UI/선택_소개.png", display.contentCenterX - 44, display.contentCenterY - 262)

	local mainReplayBtn = display.newImage("image/UI/시작화면/시작화면_처음부터.png", display.contentCenterX, display.contentCenterY  - 90)
	local mainExitBtn = display.newImage("image/UI/시작화면/시작화면_종료하기.png", display.contentCenterX, display.contentCenterY + 90)

	local mainProdInfoContent = {}
	mainProdInfoContent[1] = display.newText("개발 김다혜\n개발 박진희\n개발 이연주\n개발 이혜정", display.contentCenterX - 200, display.contentCenterY, font , 90)
	mainProdInfoContent[2] = display.newText("개발 임희진\n기획 윤수지\n디자인 송시나", display.contentCenterX + 140, display.contentCenterY - 43, font , 90)
	mainProdInfoContent[3] = display.newText("팀 이름 : WAO", display.contentCenterX + 100, display.contentCenterY + 150, font , 70)

	for i = 1, 3 do
		mainProdInfoContent[i].alpha = 0
		mainProdInfoContent[i]:setFillColor(0.7, 0.65, 0.65)
	end

-- ↓ 함수 정리 -----------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	local function tapMainMenuBoxX( event )
 		composer.hideOverlay("mainPopMenu")
 	end
	mainMenuBoxX:addEventListener("tap", tapMainMenuBoxX)

	local function tapMainReplayBtn( event )
		-- 처음부터 누르면 json 초기화 되도록
		StatusDataFirst = jsonParse("json/statusFirst.json")
		jsonSave("json/status.json", StatusDataFirst)

		local ItemData = jsonParse("json/staminaItemAmount.json")
            ItemData.coffee = 0
            ItemData.iceTea = 0
            ItemData.xylitol = 0
            jsonSave("json/staminaItemAmount.json", ItemData)
            local MinigameData = jsonParse("json/minigameResult.json")
            local StartScripData = jsonParse("json/startScriptResult.json")
            for i = 1, 7 do
                MinigameData.minigameResultArray[i] = 0
                StartScripData.startScriptResultArray[i] = 0
            end
            jsonSave("json/minigameResult.json", MinigameData)
            jsonSave("json/startScriptResult.json", StartScripData)
			

 		timer.performWithDelay(1, function()
 			composer.showOverlay("mainPopReplay", {effect = "fade", time = 150})
 		end)
 	end
	mainReplayBtn:addEventListener("tap", tapMainReplayBtn)

	local function tapMainExitBtn( event )
		native.requestExit()
 		print("게임종료")
 	end
 	mainExitBtn:addEventListener("tap", tapMainExitBtn)

	local function tapMainMenuBtn( event )
 		for i = 1, 3 do
			mainProdInfoContent[i].alpha = 0
		end
		mainReplayBtn.alpha = 1
		mainExitBtn.alpha = 1
 	end
	mainMenuBtn:addEventListener("tap", tapMainMenuBtn)

	local function tapMainProdInfoBtn( event )
 		for i = 1, 3 do
			mainProdInfoContent[i].alpha = 1
		end
		mainReplayBtn.alpha = 0
		mainExitBtn.alpha = 0
 	end
	mainProdInfoBtn:addEventListener("tap", tapMainProdInfoBtn)

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(mainMenuBox)
	sceneGroup:insert(mainMenuBoxX)
	sceneGroup:insert(mainReplayBtn)
	sceneGroup:insert(mainExitBtn)
	sceneGroup:insert(mainMenuBtn)
	sceneGroup:insert(mainProdInfoBtn)
	for i = 1, 3 do
		sceneGroup:insert(mainProdInfoContent[i])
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
