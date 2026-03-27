-----------------------------------------------------------------------------------------
--
-- tutorial.lua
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
	
-- ↓ 함수 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

------------------------------------------------------------------------------------------
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local background = display.newImage("image/UI/메인 배경.png", display.contentCenterX, display.contentCenterY)
    sceneGroup:insert(background)
    
	composer.removeScene("nameInput")
	composer.removeScene("startScreen")
	--함수 -----------------------------------------------------------------------------------------------
	local StatusData = jsonParse("json/status.json")


    if (StatusData.tutorialClear == false) then
        nextScript("tutorial", 1)
        --systemPanel("시스템")
    end
	
	StatusData.tutorialClear = true
	jsonSave("json/status.json", StatusData)
    local isTutorialEnd
    function background:tap ( event )
        print("테스트1") 
        isScriptEnd = composer.getVariable("isScriptEnd")
        if (isScriptEnd == true) then
			print("if통과")
            local tmpStatusData = jsonParse("json/status.json")
            
            
                systemPanel("이제 지도를 이용하여 이동할 수 있습니다.")
                tmpStatusData.tutorialClear = true
                jsonSave("json/status.json", tmpStatusData)
                composer.gotoScene("mainScene")
            
        end
    end
    background:addEventListener("tap", background)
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
