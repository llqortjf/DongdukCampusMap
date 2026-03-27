-----------------------------------------------------------------------------------------
--
-- ㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁㅁ.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view
    local checkGroup = display.newGroup()
	local StatusData = jsonParse("json/status.json")
	-- Called when the scene's view does not exist.
	-- 
	-- INSERT code here to initialize the scene
	-- e.g. add display objects to 'sceneGroup', add touch listeners, etc.
	
	-- create a white background to fill screen
	local background = display.newImage("image/UI/시작화면/시작화면_배경.png", display.contentCenterX, display.contentCenterY )
	local logo = display.newImage("image/UI/시작화면/시작화면_로고.png",  display.contentCenterX, display.contentCenterY )
	
    local firstStartButton = display.newImage("image/UI/시작화면/시작화면_처음부터.png")
    firstStartButton.x, firstStartButton.y = display.contentCenterX - 380, display.contentCenterY + 350
    local startButton = display.newImage("image/UI/시작화면/시작화면_시작하기.png")
    startButton.x, startButton.y = display.contentCenterX, display.contentCenterY + 350
    local exitButton = display.newImage("image/UI/시작화면/시작화면_종료하기.png")
    exitButton.x, exitButton.y = display.contentCenterX + 380, display.contentCenterY + 350 - 5

    local checkPanel = display.newImage( "image/UI/선택UI/선택UI_박스.png")
	checkPanel.x, checkPanel.y = display.contentCenterX, display.contentCenterY

	local checkText = display.newText( "스킵하시겠습니까?", display.contentCenterX, display.contentCenterY - 100, font)
	checkText.size = 100
	checkText:setFillColor(0)

    local yesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    yesButton.x, yesButton.y = display.contentCenterX - 180, display.contentCenterY + 40
    local noButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    noButton.x, noButton.y = display.contentCenterX + 180, display.contentCenterY + 40


	
	-- all objects must be added to group (e.g. self.view)
    
	sceneGroup:insert( background )
    sceneGroup:insert( logo )
    sceneGroup:insert( firstStartButton )
    sceneGroup:insert( startButton )
    sceneGroup:insert( exitButton )
    sceneGroup:insert( checkPanel )
    sceneGroup:insert( checkText )
    sceneGroup:insert( yesButton )
    sceneGroup:insert( noButton )

    checkGroup:insert(checkPanel)
    checkGroup:insert(checkText)
    checkGroup:insert(yesButton)
    checkGroup:insert(noButton)
    checkGroup.alpha = 0
    -----------------------------------------------------------------------------------------

    local function checkGroupActive ( eventName )
        checkText.text = eventName
        checkGroup.alpha = 1
    end

    function noButton:tap ( event )
        checkGroup.alpha = 0
    end
    noButton:addEventListener("tap", noButton)
    
    --함수
    function firstStartButton:tap ( event )
        checkGroupActive("처음부터 하시겠습니까?")
        function yesButton:tap(event)
            local StatusFirstData = jsonParse("json/statusFirst.json")
            jsonSave("json/status.json", StatusFirstData)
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

            checkGroup.alpha = 0
            composer.gotoScene("nameInput")
        end
        yesButton:addEventListener("tap", YesButton)
    end
    firstStartButton:addEventListener("tap", firstStartButton)
    
    function startButton:tap ( event )
        checkGroupActive("시작 하시겠습니까?")
        function yesButton:tap(event)
            checkGroup.alpha = 0
            if (StatusData.tutorialClear == false) then
                local StatusFirstData = jsonParse("json/statusFirst.json")
            jsonSave("json/status.json", StatusFirstData)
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

                composer.gotoScene("nameInput")
            else
                -- 메인 화면으로 보내기
                composer.gotoScene("mainScene")
            end
        end
        yesButton:addEventListener("tap", YesButton)
    end
    startButton:addEventListener("tap", startButton)

    function exitButton:tap ( event )
        checkGroupActive("종료 하시겠습니까?")
        function yesButton:tap(event)
            native.requestExit()
        end
        yesButton:addEventListener("tap", YesButton)
    end
    exitButton:addEventListener("tap", exitButton)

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
