-----------------------------------------------------------------------------------------
--
-- view2.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")

function scene:create( event )
	local sceneGroup = self.view
    local scriptSkipGroup = display.newGroup()
	-- Called when the scene's view does not exist.
	-- 
	-- INSERT code here to initialize the scene
	-- e.g. add display objects to 'sceneGroup', add touch listeners, etc.
	

    -- SKIP 기능
		local skipCheckPanel = display.newImage( "image/UI/선택UI/선택UI_박스.png")
		skipCheckPanel.x, skipCheckPanel.y = display.contentCenterX, display.contentCenterY

		local skipCheckText = display.newText( "스킵하시겠습니까?", display.contentCenterX, display.contentCenterY - 100, font)
		skipCheckText.size = 100
		skipCheckText:setFillColor(0)

		local skipCheckYes = display.newImage( "image/UI/선택UI/선택UI_예.png")
		skipCheckYes.x, skipCheckYes.y = display.contentCenterX - 180, display.contentCenterY + 40

		local skipCheckNo = display.newImage( "image/UI/선택UI/선택UI_아니오.png")
		skipCheckNo.x, skipCheckNo.y = display.contentCenterX + 180, display.contentCenterY + 40
		skipCheckNo:setFillColor( 0.8, 0.3 )


		
	-- all objects must be added to group (e.g. self.view)
    scriptSkipGroup:insert(skipCheckPanel)
	scriptSkipGroup:insert(skipCheckText)
	scriptSkipGroup:insert(skipCheckYes)
	scriptSkipGroup:insert(skipCheckNo)

    sceneGroup:insert(skipCheckPanel)
	sceneGroup:insert(skipCheckText)
	sceneGroup:insert(skipCheckYes)
	sceneGroup:insert(skipCheckNo)

    -------------------------------------------------------------------------------------
    ----------------------------------------------------------------------------------------------

    

	--- 스킵이벤트 ----------------------
    scriptIndex = composer.getVariable("scriptIndex")
    ScriptData = composer.getVariable("ScriptData")

    

	local function skipNo2 (event)
		--isSkipping = false
		--rightBeforeNo = true
        skipCheckPanel.alpha = 0
		skipCheckText.alpha = 0
		skipCheckYes.alpha = 0
		skipCheckNo.alpha = 0
        print("스킵아니오")
        composer.showOverlay("scriptMoveBtn")

        
		--isSkipUI = false
		--local result = timer.resume(tm)
	end
	skipCheckNo:addEventListener("tap", skipNo2)

	local function skipYes2 (event)
        scriptIndex = composer.getVariable("scriptIndex")
		isSkipping = true
        skipCheckPanel.alpha = 0
		skipCheckText.alpha = 0
		skipCheckYes.alpha = 0
		skipCheckNo.alpha = 0
		--isSkipUI = false
		while (scriptIndex <= #ScriptData - 1) do
			scriptIndex = scriptIndex + 1
		end
        nextScript( scriptName, scriptIndex, true )
        composer.showOverlay("scriptMoveBtn")
		isSkipping = false
	end
	skipCheckYes:addEventListener("tap", skipYes2)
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
