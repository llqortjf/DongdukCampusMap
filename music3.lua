-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	------- 배경 음악 -------
	playBackgroundMusic3=audio.play(musicGame_bgMusic3)

	------- 메뉴 -------
	local menu = display.newImage("image/UI/일시정지 버튼.png", display.contentWidth*0.05, display.contentHeight*0.09)

	function goMenu( event )
 		composer.showOverlay('music_menu', {isModal = true})
 		audio.pause(playBackgroundMusic3)
 	end
	menu:addEventListener("tap", goMenu)
	menu:addEventListener( "touch", function() return true; end )

	------- 효과음 -------
	local effect = audio.loadStream("BGM/샤라랑.mp3")
	function effectPlay( )
		audio.play(effect)
	end

	------- 배경화면 -------
	local bg = display.newImage("image/UI/음악 게임 UI/음악게임_배경.png")
	bg.x, bg.y = display.contentCenterX, display.contentCenterY

	------- 라운드 -------
	local round = display.newText("라운드 3",display.contentWidth/2 + 8, display.contentHeight*0.08, font)
	round:setFillColor(0)
	round.size=81
	round:setFillColor(1, 0.185, 0.5)
	
	------- 회색 음표 -------
	local noteGroup = display.newGroup()
	local note = {}
	for i=1, 6 do
		note[i]=display.newImage(noteGroup, "image/UI/음악 게임 UI/음악게임_회색음표.png")
	end
	note[1].x, note[1].y = display.contentWidth/2+400, display.contentHeight/2-45
	note[2].x, note[2].y = display.contentWidth/2-200, display.contentHeight/2-130
	note[3].x, note[3].y = display.contentWidth/2-400, display.contentHeight/2-55
	note[4].x, note[4].y = display.contentWidth/2, display.contentHeight/2-130
	note[5].x, note[5].y = display.contentWidth/2+600, display.contentHeight/2-110
	note[6].x, note[6].y = display.contentWidth/2+200, display.contentHeight/2-130
	note[2].alpha=0
	note[3].alpha=0
	note[4].alpha=0
	note[5].alpha=0
	note[6].alpha=0

	------- 분홍 음표 -------
	local noteGroup_2 = display.newGroup()
	local note_2 = {}
	for i=1, 6 do
		note_2[i]=display.newImage(noteGroup_2, "image/UI/음악 게임 UI/음악게임_분홍음표.png")
		note_2[i].alpha=0
	end
	note_2[1].x, note_2[1].y = display.contentWidth/2+400, display.contentHeight/2-45
	note_2[2].x, note_2[2].y = display.contentWidth/2-200, display.contentHeight/2-130
	note_2[3].x, note_2[3].y = display.contentWidth/2-400, display.contentHeight/2-55
	note_2[4].x, note_2[4].y = display.contentWidth/2, display.contentHeight/2-130
	note_2[5].x, note_2[5].y = display.contentWidth/2+600, display.contentHeight/2-110
	note_2[6].x, note_2[6].y = display.contentWidth/2+200, display.contentHeight/2-130

	------- 이동 음표 -------
	local obGroup = display.newGroup()
	local ob = {}
	local cnt=0
	local touchNum = 0

	------- 음악 관련 오브젝트 -------
	local musicGroup = display.newGroup()

	local musictObject = display.newImage(musicGroup, "image/UI/음악 게임 UI/음악게임_마이크.png", display.contentWidth*0.14, display.contentHeight*0.72)
	
	local faceSuccess = display.newImage(musicGroup, "image/UI/음악 게임 UI/음악게임_성공표정.png", display.contentWidth*0.255, display.contentHeight*0.73)
	faceSuccess.alpha = 0

	local faceFail = display.newImage(musicGroup, "image/UI/음악 게임 UI/음악게임_실패표정.png", display.contentWidth*0.255, display.contentHeight*0.73)
	faceFail.alpha = 0

	local faceBasic = display.newImage(musicGroup, "image/UI/음악 게임 UI/음악게임_기본표정.png", display.contentWidth*0.255, display.contentHeight*0.73)

	------- 터치 횟수 추적, 남은 터치 기회 구현 -------
	local maxTouchNum = display.newText("5", display.contentWidth*0.92, display.contentHeight*0.092, font)
	maxTouchNum.size=150
	maxTouchNum:setFillColor(1, 0.185, 0.5)
	function touchDetect()
		touchNum=touchNum+1
		maxTouchNum.text=5-touchNum
	end	

	------- 움직임 구현 함수 -------
	function move(i)
	local reverse = 1
		 	local function moving()
		 		
				if(reverse==0) then
					reverse=1
					transition.to( ob[i], { x=display.contentWidth/2+600,
					time=350, transition=easing.linear} )
				else
					reverse=0
					transition.to( ob[i], { x=display.contentWidth/2-600,
					time=350, transition=easing.linear} )
				end
			end
		timer.performWithDelay(400, moving, 0, "ob[i]")
	end

	------- 이동 음표 첫 생성 -------
	ob[1]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
	ob[1].x, ob[1].y = display.contentWidth/2-600, display.contentHeight/2-35

	------- 라운드 장면 전환 옵션 -------

	------- 터치 이벤트 함수 -------
	function controller(i)
		local function touchListener(event)

			-- 음표 맞추기 실패시 표정 이펙트
			local function listenerF( event )
				faceBasic.alpha = 0
				faceFail.alpha = 1
				timer.performWithDelay(1000, function( event ) faceFail.alpha = 0 end)
				timer.performWithDelay(1000, function( event ) faceBasic.alpha = 1 end)
				audio.play(musicGame_touchFail)
			end
			local function listenerS( event )
				faceBasic.alpha = 0
				faceSuccess.alpha = 1
				timer.performWithDelay(1000, function( event ) faceSuccess.alpha = 0 end)
				timer.performWithDelay(1000, function( event ) faceBasic.alpha = 1 end)
			end
			
			if ( event.phase == "began" ) then
				-- 드래그 시작했을 때
				event.target.isFocus = true
				display.getCurrentStage():setFocus( bg )

		 	elseif ( event.phase == "ended" or event.phase == "cancelled" ) then
		 		-- 드래그 끝났을 때
		 		display.getCurrentStage():setFocus( nil )
		 		if ( event.target.isFocus ) then
			 		event.target.isFocus = false
			 		
			 		-- 음표가 제자리에 맞춰질 때
			 		if(ob[i].x>note[i].x-100 and ob[i].x<note[i].x+100)then
			 			note[i].alpha=0
			 			note_2[i].alpha=1 -- 음표 색 변경
				 		timer.cancel("ob[i]")
				 		ob[i].alpha=0 -- 움직이는 음표 숨김
				 		effectPlay() -- 효과음
				 		timer.performWithDelay(0, listenerS) -- 표정 변경

				 		-- 음표 색 변경시 움직임 효과
				 		transition.to(note_2[i], {time=200, rotation=15})
				 		timer.performWithDelay(200, function( event )transition.to(note_2[i], {time=200, rotation=0})end)
				 		
				 		bg:removeEventListener("touch", touchListener)

				 		cnt=cnt+1

				 		-- 2번째 음표 맞추기 시작
				 		if(cnt==1)then
				 				note[2].alpha=1
				 				ob[2]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
								ob[2].x, ob[2].y = display.contentWidth/2-600, display.contentHeight/2-120
				 			move(2)
				 			controller(2)
				 		
				 		-- 3번째 음표 맞추기 시작
				 		elseif(cnt==2)then
				 				note[3].alpha=1
					 			ob[3]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
								ob[3].x, ob[3].y = display.contentWidth/2-600, display.contentHeight/2-45
				 			controller(3)
				 			move(3)

				 		-- 4번째 음표 맞추기 시작
				 		elseif(cnt==3)then
				 				note[4].alpha=1
					 			ob[4]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
								ob[4].x, ob[4].y = display.contentWidth/2-600, display.contentHeight/2-120
				 			controller(4)
				 			move(4)

				 		-- 5번째 음표 맞추기 시작
				 		elseif(cnt==4)then
				 				note[5].alpha=1
					 			ob[5]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
								ob[5].x, ob[5].y = display.contentWidth/2-600, display.contentHeight/2-100
				 			controller(5)
				 			move(5)

				 		-- 6번째 음표 맞추기 시작
				 		elseif(cnt==5)then
				 				note[6].alpha=1
					 			ob[6]=display.newImage(obGroup, "image/UI/음악 게임 UI/음악게임_이동용음표.png")
								ob[6].x, ob[6].y = display.contentWidth/2-600, display.contentHeight/2-130
				 			controller(6)
				 			move(6)

				 		-- 모든 음표 맞춰졌을 때
				 		elseif(cnt==6)then
				 			timer.performWithDelay(1500, function()
					 			composer.gotoScene("music_end")
					 		end)
				 		end

				 	-- 음표 맞추기 실패
				 	else
				 		timer.performWithDelay(0, listenerF)

				 		touchDetect() -- 터치 횟수 카운트
			 			-- 기회 소진시 실패장면 전환
			 			if(touchNum==5)then
			 				composer.gotoScene("music_fail")
			 			end
				 	end
				else
					event.target.isFocus = false
				end
			end
			return true
	 	end
	 	bg:addEventListener("touch", touchListener)
	 end

	move(1)
	controller(1)

	sceneGroup:insert(bg)
	sceneGroup:insert(musicGroup)
	sceneGroup:insert(noteGroup_2)
	sceneGroup:insert(noteGroup)
	sceneGroup:insert(obGroup)
	sceneGroup:insert(menu)	
	sceneGroup:insert(round)
	sceneGroup:insert(maxTouchNum)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
		audio.stop( playBackgroundMusic2 )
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
	-- e.g. remove display objicts, remove touch listeners, save state, etc.
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene