-----------------------------------------------------------------------------------------
--
-- computerScience3.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

-- ↓ 변수 구현 (time, background, blockGroup, quest, hint1, hint2, csResult, finish)
------------------------------------------------------------------------------------------
	local menu = display.newImage("image/UI/일시정지 버튼.png", display.contentWidth*0.9 + 12, display.contentHeight*0.15 + 4)

	local timeAttack = composer.getVariable("tA")
 	timer.resume(timeAttack)

	local time = composer.getVariable("t")

	local background = display.newImage("image/UI/컴과 게임 UI/컴과 게임 UI.png", display.contentCenterX, display.contentCenterY)

	local blockGroup = display.newGroup()
	
	local block1 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_클릭했을때.png", display.contentCenterX/3 + 30, display.contentCenterY - 250)
	local block2 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_이어폰을끼기.png", display.contentCenterX/3 + 30, display.contentCenterY + 270)
	local block3 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_헤드셋을끼기.png", display.contentCenterX/3 + 475, display.contentCenterY + 270)
	local block4 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_노래를재생.png", display.contentCenterX/3 + 920, display.contentCenterY + 270)
	local block5 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_만약소리가작크면.png", display.contentCenterX/3 + 55, display.contentCenterY + 30)
	local block6 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_소리끄기.png", display.contentCenterX/3 + 550, display.contentCenterY - 60)
	local block7 = display.newImage(blockGroup, "image/UI/컴과 게임 UI/문제3/컴과문제3_볼륨조절.png", display.contentCenterX/3 + 550, display.contentCenterY + 110)

	block1.name = "block1"
	block2.name = "block2"
	block3.name = "block3"
	block4.name = "block4"
	block5.name = "block5"
	block6.name = "block6"
	block7.name = "block7"

	local quest = display.newText("문제 3 :  헤드셋을 끼고 노래를 재생해줘. 만약 소리가 크거나 작다면 볼륨을 조절해줘.", display.contentCenterX, display.contentHeight*0.13, font, 60)
 	quest:setFillColor(1, 0.185, 0.5)

 	local hint1 = display.newText("만약 소리가 크다면~ 블럭 사이에 어떤 블럭을 끼워야 할까?", display.contentCenterX + 270, display.contentHeight*0.85, font, 50)
 	hint1:setFillColor(1, 0.753, 0.85)
 	hint1.alpha = 0

 	local hint2 = display.newText("사용되는 블럭은 총 다섯 개야!", display.contentCenterX + 420, display.contentHeight*0.8, font, 50)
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
 				if(event.target.name == "block1" or event.target.name == "block3") then
 				 		if( block1.x + 5 - 15 < block3.x and block1.x + 5 + 15 > block3.x and
 							block1.y + 138 - 15 < block3.y and block1.y + 138 + 15 > block3.y) then
 				 			audio.play(put)
 				 		end
 				end
 				if(event.target.name == "block3" or event.target.name == "block4") then
 				 		if( block3.x - 15 < block4.x and block3.x + 15 > block4.x and
 							block3.y + 105 - 15 < block4.y and block3.y + 105 + 15 > block4.y) then
 				 			audio.play(put)
 				 		end
 				end
 				if(event.target.name == "block4" or event.target.name == "block5") then
 				 		if( block4.x + 23 - 15 < block5.x and block4.x + 23 + 15 > block5.x and
 							block4.y + 195 - 15 < block5.y and block4.y + 195 + 15 > block5.y) then
 				 			audio.play(put)
 				 		end
 				end
 				if(event.target.name == "block5" or event.target.name == "block7") then
 				 		if( block5.x + 13 - 15 < block7.x and block5.x + 13 + 15 > block7.x and
 							block5.y - 15 < block7.y and block5.y + 15 > block7.y) then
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
 				timer.cancel(timeAttack)
 				composer.gotoScene('fail_cs')
 			end
 		end
 	end

 	local function somsomSuccess()
 		somsom_success.alpha = 1
 		timer.cancel(timeAttack)
 		audio.play(somSuccessSound)
 		timer.performWithDelay(1000,function()
 			somsom_success.alpha = 0
 			composer.gotoScene('success_cs')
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
 		print(5, block5.x, block5.y, 7, block7.x, block7.y)
 		if( block1.x + 5 - 15 < block3.x and block1.x + 5 + 15 > block3.x and
 			block1.y + 138 - 15 < block3.y and block1.y + 138 + 15 > block3.y and
 				block3.x - 15 < block4.x and block3.x + 15 > block4.x and
 				block3.y + 105 - 15 < block4.y and block3.y + 105 + 15 > block4.y and
 					block4.x + 23 - 15 < block5.x and block4.x + 23 + 15 > block5.x and
 					block4.y + 195 - 15 < block5.y and block4.y + 195 + 15 > block5.y) then
 			if(block5.x + 13 - 15 < block7.x and block5.x + 13 + 15 > block7.x and
 				block5.y - 15 < block7.y and block5.y + 15 > block7.y) then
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
 		audio.play(mouseClick)
 		composer.showOverlay('cs_menu', {isModal = true})
 	end

 	block1:addEventListener("touch", dragBlock)
 	block2:addEventListener("touch", dragBlock)
 	block3:addEventListener("touch", dragBlock)
 	block4:addEventListener("touch", dragBlock)
 	block5:addEventListener("touch", dragBlock)
 	block6:addEventListener("touch", dragBlock)
 	block7:addEventListener("touch", dragBlock)

 	--timeAttack = timer.performWithDelay(1000, counter, 61)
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
		timer.cancel(timeAttack)
	elseif phase == "did" then
		-- Called when the scene is now off screen
		composer.removeScene('computerScience3')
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