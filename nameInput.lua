-----------------------------------------------------------------------------------------
--
-- nameInputScene.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view
	local checkGroup = display.newGroup()
	local StatusData = jsonParse("json/status.json")
    StatusData.tutorialClear = false
	

    --print(StatusData.tutorialClear)
	-- Called when the scene's view does not exist.
	-- 
	-- INSERT code here to initialize the scene
	-- e.g. add display objects to 'sceneGroup', add touch listeners, etc.
	
	-- create a white background to fill screen
	local background = display.newImage("image/UI/이름입력_배경.png", display.contentCenterX, display.contentCenterY )

    local completeButton = display.newImage("image/UI/이름입력_완료.png")
    completeButton.x, completeButton.y = display.contentCenterX, display.contentCenterY + 350


	-- 유저 인풋
	local nameField
	userNameInputGroup = display.newGroup()

	local userName = ""
	local function textListener( event )
		if ( event.phase == "began" ) then
			-- User begins editing "nameField"
			print(event.startPosition)
		elseif ( event.phase == "ended" or event.phase == "submitted" ) then
			-- Output resulting text from "nameField"
			userName = event.target.text
		elseif ( event.phase == "editing" ) then
			userName = event.target.text
		end
	end
	-- Create text field
	nameField = native.newTextField(display.contentCenterX, display.contentCenterY -55, display.contentWidth * 0.3, display.contentHeight * 0.11)
	nameField:addEventListener( "userInput", textListener )
	nameField.font = native.newFont(font, 50)
	nameField.align = "center"
	nameField.placeholder = "당신의 이름은?"
	nameField:resizeFontToFitHeight()
	userNameInputGroup:insert(nameField)

	--local checkPanel = display.newImage( "image/UI/선택UI/선택UI_박스.png")
	--checkPanel.x, checkPanel.y = display.contentCenterX, display.contentCenterY

	local checkText = display.newText( "", display.contentCenterX, display.contentHeight * 0.6, font)
	checkText.size = 100
	checkText:setFillColor(0)

    local yesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    yesButton.x, yesButton.y = display.contentCenterX - 180, display.contentHeight * 0.7
    local noButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    noButton.x, noButton.y = display.contentCenterX + 180, display.contentHeight * 0.7



	
	-- all objects must be added to group (e.g. self.view)
	sceneGroup:insert( background )
    sceneGroup:insert( completeButton )
	sceneGroup:insert(nameField)
	--sceneGroup:insert( checkPanel )
    sceneGroup:insert( checkText )
    sceneGroup:insert( yesButton )
    sceneGroup:insert( noButton )

    --checkGroup:insert(checkPanel)
    checkGroup:insert(checkText)
    checkGroup:insert(yesButton)
    checkGroup:insert(noButton)
    checkGroup.alpha = 0
    -----------------------------------------------------------------------------------------
	
    --함수 ------------------------------------------------------------------------------------
	-------------------------------------------------------------------------------------------
	local function checkGroupActive ( eventName )
        checkText.text = eventName
		completeButton.alpha = 0
        checkGroup.alpha = 1
    end

    function noButton:tap ( event )
        checkGroup.alpha = 0
		completeButton.alpha = 1
    end
    noButton:addEventListener("tap", noButton)

	function yesButton:tap ( event )
		if (StatusData.tutorialClear == false) then
			StatusData.userName = userName
			
			jsonSave("json/status.json", StatusData)
			print(userName)
			nameField:removeSelf()
			checkGroup.alpha = 0
			composer.gotoScene("tutorial")
		end
	end
	yesButton:addEventListener("tap", yesButton)

    function completeButton:tap ( event )
		local tmpStatusData = jsonParse("json/status.json")
		local tmpName = tmpStatusData.userName
		checkGroupActive("[" .. userName .. "]으로 플레이하시겠습니까?")
        
    end
    completeButton:addEventListener("tap", completeButton)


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
