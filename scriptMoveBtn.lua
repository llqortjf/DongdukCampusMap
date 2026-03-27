-----------------------------------------------------------------------------------------
--
-- scriptMoveBtn.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")

function scene:create( event )
	local sceneGroup = self.view
    
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	print("버튼 생성")

	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
	elseif phase == "did" then
		-- Called when the scene is now on screen
		-- 
        local scriptMoveGroup = display.newGroup()
	-- Called when the scene's view does not exist.
	-- 
	-- INSERT code here to initialize the scene
	-- e.g. add display objects to 'sceneGroup', add touch listeners, etc.
	
    nextButton = display.newImage("image/UI/대화UI/대화창UI_화살표.png")
	nextButton.x, nextButton.y = display.contentWidth * 0.9, display.contentHeight * 0.75

	previousButton = display.newImage("image/UI/대화UI/대화창UI_화살표_반대.png")
	previousButton.x, previousButton.y = display.contentWidth * 0.82, display.contentHeight * 0.75
		
	-- all objects must be added to group (e.g. self.view)
    
    scriptMoveGroup:insert(nextButton)
	scriptMoveGroup:insert(previousButton)

    sceneGroup:insert(nextButton)
    sceneGroup:insert(previousButton)
    -------------------------------------------------------------------------------------
    ----------------------------------------------------------------------------------------------

    ScriptData = composer.getVariable("ScriptData")
    print("다음 버튼 생성")
    scriptIndex = composer.getVariable("scriptIndex")
    function nextButton:tap( event )
        scriptIndex = composer.getVariable("scriptIndex")
        composer.setVariable("tapWhileEffecting", false)
        isEffecting = composer.getVariable("isEffecting")
        --print("tap")
        if (scriptIndex == #ScriptData) then
            --print("마지막 버튼")
            nextScript( scriptName, scriptIndex + 1)
        end
		if (isEffecting == true) then
			composer.setVariable("tapWhileEffecting", true)
            --print("텍스트 애니메이션 진행중")
			return
		end
        if (scriptIndex < #ScriptData) then
            print(scriptIndex)
            --print("다음확인")
            nextScript( scriptName, scriptIndex + 1 )
        end
	end
	nextButton:addEventListener("tap", nextButton)
    
    function previousButton:tap( event )
        
        scriptIndex = composer.getVariable("scriptIndex")
        if (scriptIndex == 1) then
            
        else
            nextScript( scriptName, scriptIndex - 1 )
        end
        print(scriptIndex)
		
		
	end
	previousButton:addEventListener("tap", previousButton)
		-- INSERT code here to make the scene come alive
		-- e.g. start timers, begin animation, play audio, etc.
	end	
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	print("버튼씬 하이드")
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
