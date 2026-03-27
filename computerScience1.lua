-----------------------------------------------------------------------------------------
--
-- computerScience1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 구현 (time, background, blockGroup, quest, hint1, hint2, csResult, finish)
------------------------------------------------------------------------------------------
	local menu = display.newImage("image/UI/일시정지 버튼.png", display.contentWidth*0.9 + 12, display.contentHeight*0.15 + 4)

	local time = display.newText(60, display.contentWidth*0.9 + 10, display.contentHeight*0.95 - 5, font, 100)
 	time:setFillColor(1, 0.956, 0.975)
 	time.alpha = 0.5

	local background = display.newImage("image/UI/컴과 게임 UI/컴과 게임 UI.png", display.contentCenterX, display.contentCenterY)
	
	local blockGroup = display.newGroup()
	
	local block1 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제1/컴과문제1_클릭했을때.png", display.contentCenterX/3 + 75, display.contentCenterY - 170)
	local block2 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제1/컴과문제1_앞으로이동하기.png", display.contentCenterX/3 + 680, display.contentCenterY + 100)
	local block3 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제1/컴과문제1_이라고말하기.png", display.contentCenterX/3 + 80, display.contentCenterY + 100)
	local block4 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제1/컴과문제1_안녕.png", display.contentCenterX/3 - 90, display.contentCenterY + 280)
	local block5 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제1/컴과문제1_Hi.png", display.contentCenterX/3 + 110, display.contentCenterY + 280)
	block1.name = "block1"
	block2.name = "block2"
	block3.name = "block3"
	block4.name = "block4"
	block5.name = "block5"

	local quest = display.newText("문제 1 :  앞으로 이동한 다음 안녕이라고 말해줘.", display.contentCenterX, display.contentHeight*0.13, font, 70)
 	quest:setFillColor(1, 0.185, 0.5)

 	local hint1 = display.newText("~이라고 말하기 블럭 빈칸에 어떤 블럭을 끼워야 할까?", display.contentCenterX + 280, display.contentHeight*0.85, font, 50)
 	hint1:setFillColor(1, 0.753, 0.85)
 	hint1.alpha = 0

 	local hint2 = display.newText("사용되는 블럭은 총 네 개야!", display.contentCenterX + 430, display.contentHeight*0.8, font, 50)
 	hint2:setFillColor(1, 0.185, 0.5)
 	hint2.alpha = 0

 	local csResult = 0

 	local somsom = display.newImage("image/UI/컴과 게임 UI/컴과게임_솜솜.png", display.contentCenterX + 680, display.contentCenterY + 220)
 	local somsom_success = display.newImage("image/UI/컴과 게임 UI/컴과게임_성공솜솜.png", display.contentCenterX + 662.5, display.contentCenterY + 193)
 	local somsom_fail = display.newImage("image/UI/컴과 게임 UI/컴과게임_실패솜솜.png", display.contentCenterX + 662.5, display.contentCenterY + 193)

 	somsom_success.alpha = 0
 	somsom_fail.alpha = 0

------------------------------------------------------------------------------------------
-- ↑ 변수 구현 (time, background, blockGroup, quest, hint1, hint2, csResult, finish)


-- ↓ 스크래치 블럭 조합 및 결과 판정함수 구현 () --------------------------------------------
------------------------------------------------------------------------------------------
	local function dragBlock( event )
 		if( event.phase == "began" ) then
 			display.getCurrentStage():setFocus( event.target )
 			event.target.isFocus = true
 			-- 드래그 시작할 때
 			event.target.initX = event.target.x
 			event.target.initY = event.target.y
 			audio.play(mouseClick)
 		elseif( event.phase == "moved" ) then

 			if ( event.target.isFocus ) then
 				-- 드래그 중일 때
 				event.target.x = event.xStart + event.xDelta - event.target.parent.x
 				event.target.y = event.yStart + event.yDelta - event.target.parent.y
 			end

 		elseif ( event.phase == "ended" or event.phase == "cancelled") then
 			if ( event.target.isFocus ) then
 				display.getCurrentStage():setFocus( nil )
 				event.target.isFocus = false
 				-- 드래그 끝났을 때
 				 	print(event.target.name)
 				 	if(event.target.name == "block1" or event.target.name == "block2") then
 				 		if( block2.x + 5 - 15 < block1.x and block2.x + 5 + 15 > block1.x and
 							block2.y - 188 - 15 < block1.y and block2.y - 188 + 15 > block1.y) then
 				 			audio.play(put)
 				 		end
 				 	end
 				 	if(event.target.name == "block2" or event.target.name == "block3") then
 				 		if( block2.x + 2.5 - 15 < block3.x and block2.x + 2.5 + 15 > block3.x and
 							block2.y + 145.5 - 15 < block3.y and block2.y + 145.5 + 15 > block3.y) then
 				 			audio.play(put)
 				 		end
 				 	end
 				 	if(event.target.name == "block3" or event.target.name == "block4") then
 				 		if( block3.x - 138 - 15 < block4.x and block3.x - 138 + 15 > block4.x and
 							block3.y - 7 - 15 < block4.y and block3.y - 7 + 15 > block4.y) then
 								audio.play(put)
 				 		end							
 					end
 			else
 				display.getCurrentStage():setFocus( nil )
 				event.target.isFocus = false
 			end
 		end
 	end

 	local function counter( event )
 		time.text = time.text - 1

 		if(time.text == '10') then
 			time:setFillColor(1, 0.185, 0.5)
 		end

 		if(time.text == '-1') then
 			time.alpha = 0
 			if(csResult ~= 1) then
 				composer.gotoScene('fail_cs')
 			end
 		end
 	end

 	local function somsomSuccess()
 		somsom_success.alpha = 1
 		timer.pause(timeAttack)
 		composer.setVariable("tA", timeAttack)
 		composer.setVariable("t", time)
 		audio.play(somSuccessSound)
 		timer.performWithDelay(1000,function()
 			somsom_success.alpha = 0
 			composer.gotoScene('computerScience2')
 		end)
 	end

 	local function somsomFail()
 		somsom_fail.alpha = 1
 		audio.play(somFailSound)
 		timer.performWithDelay(1000, function()
 		somsom_fail.alpha = 0
 		end)
 	end

 	local function tapSomsom( event )
 		if( block2.x + 5 - 15 < block1.x and block2.x + 5 + 15 > block1.x and
 				block2.y - 188 - 15 < block1.y and block2.y - 188 + 15 > block1.y and
 					block2.x + 2.5 - 15 < block3.x and block2.x + 2.5 + 15 > block3.x and
 					block2.y + 145.5 - 15 < block3.y and block2.y + 145.5 + 15 > block3.y) then
 			if(block3.x - 138 - 15 < block4.x and block3.x - 138 + 15 > block4.x and
 				block3.y - 7 - 15 < block4.y and block3.y - 7 + 15 > block4.y) then
 				somsomSuccess()
 			else
 				hint1.alpha = 1
 				somsomFail()
 			end
 		else
 			hint2.alpha = 1
 			somsomFail()
 		end
 	end

 	function tapMenu( event )
 		timer.pause(timeAttack)
 		composer.setVariable("tA", timeAttack)
 		audio.play(mouseClick)
 		composer.showOverlay('cs_menu', {isModal = true})
 	end

 	block1:addEventListener("touch", dragBlock)
 	block2:addEventListener("touch", dragBlock)
 	block3:addEventListener("touch", dragBlock)
 	block4:addEventListener("touch", dragBlock)
 	block5:addEventListener("touch", dragBlock)
 	timeAttack = timer.performWithDelay(1000, counter, 61)
	
 	somsom:addEventListener("tap", tapSomsom)
 	menu:addEventListener("tap", tapMenu)
------------------------------------------------------------------------------------------
-- ↑ 스크래치 블럭 조합 및 결과 판정함수 구현 () --------------------------------------------


-- ↓ 씬 정리 ------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
	sceneGroup:insert(background)
	sceneGroup:insert(quest)
	sceneGroup:insert(hint1)
	sceneGroup:insert(hint2)
	sceneGroup:insert(time)
	sceneGroup:insert(menu)
	sceneGroup:insert(somsom)
	sceneGroup:insert(somsom_success)
	sceneGroup:insert(somsom_fail)
	sceneGroup:insert(blockGroup)
------------------------------------------------------------------------------------------
-- ↑ 씬 정리 ------------------------------------------------------------------------------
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
			--timer.cancel(timeAttack)
	elseif phase == "did" then
		-- Called when the scene is now off screen
		composer.removeScene('computerScience1')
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