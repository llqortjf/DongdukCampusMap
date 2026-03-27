-----------------------------------------------------------------------------------------
--
-- card_menu.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
    local sceneGroup = self.view
    
----- ↓ background ----------------------------------------------------------------------

    local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
     background:setFillColor(0,0.5)
-----------------------------------------------------------------------------------------

----- ↓ menu ----------------------------------------------------------------------------

    local setMenu = display.newImageRect("image/UI/시스템창.png", 1000,500)
        setMenu.x, setMenu.y = display.contentWidth/2, display.contentHeight/2
        
     local cancelB = display.newImageRect("image/UI/선택UI/선택UI_끄기버튼.png", 80, 70)
        cancelB.x, cancelB.y = display.contentWidth*0.71, display.contentHeight*0.325
        
-----------------------------------------------------------------------------------------
        
----- ↓ button --------------------------------------------------------------------------
    
    local continue = display.newImageRect("image/UI/선택UI/겜중메뉴UI_계속하기.png", 479,172)
        continue.x, continue.y = display.contentWidth*0.5, display.contentHeight*0.6
    
    local stop = display.newImageRect("image/UI/선택UI/겜중메뉴UI_그만하기.png", 479,172)
        stop.x, stop.y = display.contentWidth*0.5, display.contentHeight*0.45
    
    function cancelTap( event )
        local timeAttack = composer.getVariable("timeAttack")
        local delay = composer.getVariable("delay")
            timer.resume(delay)
            timer.resume(timeAttack)
        composer.hideOverlay('menu')
        audio.resume(backSound)
        audio.play(clickSound)
     end
     
     function stopGame( event )
         -----------------------------------------------------------------------------------------
    -------------------------------- 변경된 부분 -----------------------------------------------
        audio.stop(backSound)
        composer.removeScene("card_game")   
        if (timeAttack ~= nil) then
            timer.cancel(timeAttack)
        end
        if (delay ~= nil) then
            timer.cancel(delay)
        end
        composer.gotoScene("firstMap")
    -----------------------------------------------------------------------------------------

        audio.play(clickSound)
    end
     
    cancelB:addEventListener("tap", cancelTap)
    continue:addEventListener("tap", cancelTap)
    stop:addEventListener("tap",stopGame)
    
-----------------------------------------------------------------------------------------

----- ↓ layer group ---------------------------------------------------------------------

     sceneGroup:insert(background)
     sceneGroup:insert(setMenu)
     sceneGroup:insert(cancelB)
     sceneGroup:insert(continue)
     sceneGroup:insert(stop)
     sceneGroup:insert(continue)
-----------------------------------------------------------------------------------------

end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase

	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
        
        audio.play(clickSound)
 
    elseif phase == "did" then
		-- Called when the scene is now on screen
		-- 
		-- INSERT code here to make the scene come alive
		-- e.g. start timers, begin animation, play audio, etc.
        
        audio.play(clickSound)
        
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

--------------------
    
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


