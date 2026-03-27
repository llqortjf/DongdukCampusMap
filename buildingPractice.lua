-----------------------------------------------------------------------------------------
--
-- view2.lua
--
-----------------------------------------------------------------------------------------
local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")
isScriptEnd = false

function scene:create( event )
	local sceneGroup = self.view
	local background = display.newImage("image/배경/솜솜배경/배경_인문관내부.png", display.contentCenterX, display.contentCenterY)

    --local StatusData = jsonParse("json/status.json")

    local buildingExampleIndex = 0
    
    function background:tap ( event )
        print(isScriptEnd)
        isScriptEnd = composer.getVariable("isScriptEnd")
        local minigameClear = composer.getVariable("minigameClear")
        local minigameDone = nil
        print(isScriptEnd)

        -- 미니게임을 수행한 경우
        if (minigameClear ~= nil) then
            minigameDone = minigameClear
        end

        --처음 입장
        if (buildingExampleIndex == 0) then
            nextScript("building6Start", 1, false)
            buildingExampleIndex = 1
        -- 미니게임 수행 후
        elseif (buildingExampleIndex == 2) then
            -- 미니게임 성공
            if (minigameDone == true) then
                nextScript("building6Clear", 1, false)
                buildingExampleIndex = 3


            -- 미니게임 실패
            else
                nextScript("building6Fail", 1, false)
                buildingExampleIndex = 3
            end    
        end

        -- 대화가 다 끝난 경우
        if (isScriptEnd == true) then
            -- building6Start 대사 단계였을 때
            if (buildingExampleIndex == 1) then
                buildingExampleIndex = 2
                isScriptEnd = false
                --미니게임 씬으로
                composer.gotoScene("buildingminigamepractice")

            -- building6Start단계가 아니며 미니게임 결과가 존재할 때
            elseif (minigameDone ~= nil) then
                -- 지도씬으로
                local timer = timer.performWithDelay(1000, function()
                    composer.gotoScene("firstMap")
                end)
            end
        end
        --확인용
        print(buildingExampleIndex .. "건물")
    end
    background:addEventListener("tap", background)
    sceneGroup:insert(background)
	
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
