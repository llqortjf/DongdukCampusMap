-----------------------------------------------------------------------------------------
--
-- library.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	--배경 이미지 추가

	local bg = display.newImage("image/UI/춘강 게임 UI/춘강게임_책닦기배경.png", display.contentCenterX, display.contentCenterY)
	
	------- 효과음 -------
	function effectPlay( )
		local effectChannel = audio.play(library_cleanSound, {channel=2, loops=0})
	end

	------- 메뉴 -------
	local menu = display.newImage("image/UI/일시정지 버튼.png", display.contentWidth*0.05, display.contentHeight*0.09)

 	function goMenu( event )
 		audio.play(library_systemButton)
 		audio.pause(playBackgroundMusic)
 		timer.pause(timeAttack)
 		composer.setVariable("tA", timeAttack)
 		composer.showOverlay('library_menu', {isModal = true})
 	end
	menu:addEventListener("tap", goMenu)
	menu:addEventListener( "touch", function() return true; end )

	local time= display.newText(90, display.contentCenterX+850, display.contentCenterY-450, font)
	time:setFillColor(1, 0.185, 0.5)
	time.size = 180

	-- 타이머 이미지
	local timerIMG = display.newImage("image/UI/춘강 게임 UI/춘강게임_제한시간.png", display.contentWidth*0.88, display.contentHeight*0.076)



	-- 타이머 함수
	local function counter( event )
		time.text = time.text - 1

		if( time.text == '5' ) then
			time:setFillColor(1, 0, 0)
		end

		if( time.text == '-1') then
			time.alpha = 0

			composer:gotoScene("library_fail")
		end


	end

	-- 책에 번호 부여
	local bookFinGroup = display.newGroup()
	local bookFin_1 = {}
	for i=1, 3 do
		bookFin_1[i] = {}
	end
	local bookFin_2 = {}
	for i=1, 3 do
		bookFin_2[i] = {}
	end

	for i=1, 3 do
		for j=1, 3 do
			bookFin_1[i][j]=display.newImage(bookFinGroup, "image/UI/춘강 게임 UI/책_훼손/사과_"..i..j..".png")
			bookFin_1[i][j].x, bookFin_1[i][j].y=display.contentWidth, display.contentHeight
			bookFin_1[i][j].alpha=0
		end
	end

	for i=1, 3 do
		for j=1, 3 do
			bookFin_2[i][j]=display.newImage(bookFinGroup, "image/UI/춘강 게임 UI/책_훼손/문학_"..i..j..".png")
			bookFin_2[i][j].x, bookFin_2[i][j].y=display.contentWidth, display.contentHeight
			bookFin_2[i][j].alpha=0
		end
	end

	bookFin_1[1][2].id1 = 1
	bookFin_1[1][3].id1 = 2
	bookFin_1[2][3].id1 = 3
	bookFin_1[3][1].id1 = 4
	bookFin_1[3][3].id1 = 5

	bookFin_2[1][1].id1 = 1
	bookFin_2[1][2].id1 = 2
	bookFin_2[2][1].id1 = 3
	bookFin_2[2][3].id1 = 4
	bookFin_2[3][2].id1 = 5
	bookFin_2[3][3].id1 = 6		

	--책 이미지 구현
	local bookGroup = display.newGroup()
	local bookOPGroup = display.newGroup()

	local book_1 = {}
	local book_2 = {}
	local bookDt_1 = {}
	local bookDt_2 = {}
	local bookOP_1 = {}
	local bookOP_2 = {}
	local bookOP_CL_1 = {}
	local bookOP_CL_2 = {}

	index_1=1
	for x=1, 3 do
		for y=1, 3 do
			cnt=0
			for i=1, 5 do
				if(bookFin_1[x][y].id1 ~= nil and cnt==0 and index_1==i)then
					cnt=cnt+1
					index_1=index_1+1
					book_1[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_원본/사과_"..x..y..".png", 0, 0)
					book_1[i].id1=i
					book_1[i].alpha=0

					bookDt_1[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_훼손/사과_"..x..y..".png")
					bookDt_1[i].x,bookDt_1[i].y=display.contentWidth*0.1+(i-1)*150,display.contentCenterY+430
					bookDt_1[i].id1=i

					bookOP_1[i]=display.newImage(bookOPGroup, "image/UI/춘강 게임 UI/책_훼손/사과_"..x..y..".png")
					bookOP_1[i].x,bookOP_1[i].y=display.contentCenterX+180, display.contentCenterY-50
					bookOP_1[i].id1=i
					bookOP_1[i].alpha=0
					bookOP_1[i]:scale(2.2, 2.2)		

					bookOP_CL_1[i]=display.newImage(bookOPGroup, "image/UI/춘강 게임 UI/책_원본/사과_"..x..y..".png")
					bookOP_CL_1[i].x,bookOP_CL_1[i].y=display.contentCenterX+180, display.contentCenterY-50
					bookOP_CL_1[i].id1=i
					bookOP_CL_1[i].alpha=0
					bookOP_CL_1[i]:scale(2.2, 2.2)			
				end
			end
		end
	end

		book_1[1].name="320.08 97커" --얼룩
		bookOP_1[1].id2="얼룩"

		book_1[2].name="320.08 98겨" --먼지
		bookOP_1[2].id2="먼지"

		book_1[3].name="320.08 99거" --깨끗
		bookOP_1[3].id2="깨끗"

		book_1[4].name="320.08 99겨" --먼지
		bookOP_1[4].id2="먼지"

		book_1[5].name="321.04 99가" --찢어짐
		bookOP_1[5].id2="찢어짐"

	index_2=1
	for x=1, 3 do
		for y=1, 3 do
			cnt=0
			for i=1, 6 do
				if(bookFin_2[x][y].id1 ~= nil and cnt==0 and index_2==i)then
					cnt=cnt+1
					index_2=index_2+1
					book_2[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_원본/문학_"..x..y..".png", 0, 0)
					book_2[i].id1=i
					book_2[i].alpha=0

					bookDt_2[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_훼손/문학_"..x..y..".png")
					bookDt_2[i].x,bookDt_2[i].y=display.contentWidth*0.5+(i-1)*150,display.contentCenterY+430
					bookDt_2[i].id1=i

					bookOP_2[i]=display.newImage(bookOPGroup, "image/UI/춘강 게임 UI/책_훼손/문학_"..x..y..".png")
					bookOP_2[i].x,bookOP_2[i].y=display.contentCenterX+180, display.contentCenterY-50
					bookOP_2[i].id1=i
					bookOP_2[i].alpha=0
					bookOP_2[i]:scale(2.2, 2.2)

					bookOP_CL_2[i]=display.newImage(bookOPGroup, "image/UI/춘강 게임 UI/책_원본/문학_"..x..y..".png")
					bookOP_CL_2[i].x,bookOP_CL_2[i].y=display.contentCenterX+180, display.contentCenterY-50
					bookOP_CL_2[i].id1=i
					bookOP_CL_2[i].alpha=0
					bookOP_CL_2[i]:scale(2.2, 2.2)
				end
			end
		end
	end
		book_2[1].name="811.6 박211ㄷeㅂ" -- 깨끗
		bookOP_2[1].id2="깨끗"

		book_2[2].name="811.6 박211ㄷhㅂ" -- 얼룩
		bookOP_2[2].id2="얼룩"

		book_2[3].name="813.6 구13ㅇ" -- 먼지
		bookOP_2[3].id2="먼지"

		book_2[4].name="813.6 지24ㅅ" -- 찢어짐
		bookOP_2[4].id2="찢어짐"

		book_2[5].name="813.6 신233ㄱe" --찢어짐
		bookOP_2[5].id2="찢어짐"

		book_2[6].name="813.6 신234ㄱe" -- 얼룩
		bookOP_2[6].id2="얼룩"

	local BOOKGROUP_dt = display.newGroup()
	local BOOKGROUP_cl = display.newGroup()

		BOOKGROUP_dt:insert(bookDt_1[3])
		BOOKGROUP_dt:insert(bookDt_2[3])
		BOOKGROUP_dt:insert(bookDt_1[1])
		BOOKGROUP_dt:insert(bookDt_1[4])
		BOOKGROUP_dt:insert(bookDt_1[5])
		BOOKGROUP_dt:insert(bookDt_2[5])
		BOOKGROUP_dt:insert(bookDt_2[2])
		BOOKGROUP_dt:insert(bookDt_1[2])
		BOOKGROUP_dt:insert(bookDt_2[6])
		BOOKGROUP_dt:insert(bookDt_2[4])
		BOOKGROUP_dt:insert(bookDt_2[1])

		BOOKGROUP_cl:insert(book_1[3])
		BOOKGROUP_cl:insert(book_2[3])
		BOOKGROUP_cl:insert(book_1[1])
		BOOKGROUP_cl:insert(book_1[4])
		BOOKGROUP_cl:insert(book_1[5])
		BOOKGROUP_cl:insert(book_2[5])
		BOOKGROUP_cl:insert(book_2[2])
		BOOKGROUP_cl:insert(book_1[2])
		BOOKGROUP_cl:insert(book_2[6])
		BOOKGROUP_cl:insert(book_2[4])
		BOOKGROUP_cl:insert(book_2[1])

	for i=1, 11 do
		BOOKGROUP_dt[i].x, BOOKGROUP_dt[i].y = display.contentCenterX +10 + 165 * (i-6), display.contentCenterY + 440
		BOOKGROUP_cl[i].x, BOOKGROUP_cl[i].y = display.contentCenterX +10 + 165 * (i-6), display.contentCenterY + 440
	end

	local cleanerGroup = display.newGroup()
	cleaner = {}

	cleaner[1] = display.newImage(cleanerGroup, "image/UI/춘강 게임 UI/춘강게임_걸레.png", display.contentCenterX-390, display.contentCenterY-60)
	cleaner[2] = display.newImage(cleanerGroup, "image/UI/춘강 게임 UI/춘강게임_먼지털이.png", display.contentCenterX-620, display.contentCenterY-110)
	cleaner[3] = display.newImage(cleanerGroup, "image/UI/춘강 게임 UI/춘강게임_테이프.png", display.contentCenterX-400, display.contentCenterY+190)
	cleaner[1].id=1
	cleaner[2].id=2
	cleaner[3].id=3

	-- 드래그 함수
	local num_1
	local num_2
	local num_3
	local function dragCleaner( event )
 		if( event.phase == "began" ) then
 			num_1 = 0
 			num_2 = 0
 			num_3 = 0

 			display.getCurrentStage():setFocus( event.target )
 			event.target.isFocus = true
 			-- 드래그 시작할 때
 			event.target.initX = event.target.x
 			event.target.initY = event.target.y

 		elseif ( event.target.isFocus ) then	
 			if( event.phase == "moved" ) then
 				-- 드래그 중일 때
 				event.target.x = event.xStart + event.xDelta
 				event.target.y = event.yStart + event.yDelta

 				for i=1, 5 do
 					if bookOP_1[i].alpha==1 then
 						if bookOP_1[i].id2 == "얼룩"then
	 						if event.target.id==1 and
	 							bookOP_1[i].x-70<event.target.x and bookOP_1[i].x+70>event.target.x and
	 							bookOP_1[i].y+50>event.target.y and bookOP_1[i].y-50<event.target.y then
	 							num_1=num_1+1
	 							 if(num_1>=30)then
	 								transition.to(bookOP_1[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_1[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_1[i]:addEventListener("tap", closeBook_1)
		 							end)
		 						end
	 						end
	 					elseif bookOP_1[i].id2 == "먼지"then
	 						if event.target.id==2 and
	 							bookOP_1[i].x-70<event.target.x and bookOP_1[i].x+70>event.target.x and
	 							bookOP_1[i].y+100>event.target.y and bookOP_1[i].y-50<event.target.y then
	 							num_2=num_2+1
	 							 if(num_2>=30)then
	 								transition.to(bookOP_1[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_1[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_1[i]:addEventListener("tap", closeBook_1)
		 							end)
		 						end
	 						end
	 					elseif bookOP_1[i].id2 == "찢어짐"then
	 						if event.target.id==3 and
	 							bookOP_1[i].x-70<event.target.x and bookOP_1[i].x+70>event.target.x and
	 							bookOP_1[i].y+50>event.target.y and bookOP_1[i].y-50<event.target.y then
	 							num_3=num_3+1
	 							 if(num_3>=5)then
	 								transition.to(bookOP_1[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_1[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_1[i]:addEventListener("tap", closeBook_1)
		 							end)
		 						end
	 						end
	 					end
 					end
 				end

 				for i=1, 6 do
 					if bookOP_2[i].alpha==1 then
 						if bookOP_2[i].id2 == "얼룩"then
	 						if event.target.id==1 and
	 							bookOP_2[i].x-70<event.target.x and bookOP_2[i].x+70>event.target.x and
	 							bookOP_2[i].y+50>event.target.y and bookOP_2[i].y-50<event.target.y then
	 							num_1=num_1+1
	 							 if(num_1>=30)then
	 								transition.to(bookOP_2[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_2[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_2[i]:addEventListener("tap", closeBook_2)
		 							end)
		 						end
	 						end
	 					elseif bookOP_2[i].id2 == "먼지"then
	 						if event.target.id==2 and
	 							bookOP_2[i].x-70<event.target.x and bookOP_2[i].x+70>event.target.x and
	 							bookOP_2[i].y+100>event.target.y and bookOP_2[i].y-50<event.target.y then
	 							num_2=num_2+1
	 							 if(num_2>=30)then
	 								transition.to(bookOP_2[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_2[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_2[i]:addEventListener("tap", closeBook_2)
		 							end)
		 						end
	 						end
	 					elseif bookOP_2[i].id2 == "찢어짐"then
	 						if event.target.id==3 and
	 							bookOP_2[i].x-70<event.target.x and bookOP_2[i].x+70>event.target.x and
	 							bookOP_2[i].y+50>event.target.y and bookOP_2[i].y-50<event.target.y then
	 							num_3=num_3+1
	 							 if(num_3>=5)then
	 								transition.to(bookOP_2[i], {time=1000, alpha=0})
		 							transition.to(bookOP_CL_2[i], {time=500, alpha=1})
		 							effectPlay()
		 							timer.performWithDelay(1000, function()
		 							bookOP_CL_2[i]:addEventListener("tap", closeBook_2)
		 							end)
		 						end
	 						end
	 					end
 					end
 				end

 			elseif ( event.phase == "ended" or event.phase == "cancelled") then
	 			-- 드래그 끝났을 때
	 			display.getCurrentStage():setFocus( nil )
	 			event.target.isFocus = false
	 		end
 		end
 	end

 	local flag_1=0
 	local flag_2=0
 	function closeBook_1( event )
 		audio.play(library_mouseClick)
 		bookOP_1[event.target.id1].alpha=0
 		bookOP_CL_1[event.target.id1].alpha=0

 		bookDt_1[event.target.id1].alpha=0
 		book_1[event.target.id1].alpha=1

 		local cnt_1=0
 		for i=1, 5 do
 			if book_1[i].alpha==1 then
 				cnt_1=cnt_1+1
 			end
 		end

 		if cnt_1==5 then
 			flag_1=1
 		end

 		if(flag_1==1 and flag_2==1)then
 			composer.setVariable("tA", timeAttack)
 			composer.setVariable("t", time)
	 		composer.gotoScene("library2")
	 	end

 		return true
 	end

 	function closeBook_2( event )
 		audio.play(library_mouseClick)
 		bookOP_2[event.target.id1].alpha=0
 		bookOP_CL_2[event.target.id1].alpha=0

 		bookDt_2[event.target.id1].alpha=0
 		book_2[event.target.id1].alpha=1

 		local cnt_2=0
 		for i=1, 6 do
 			if book_2[i].alpha==1 then
 				cnt_2=cnt_2+1
 			end
 		end

 		if cnt_2==6 then
 			flag_2=1
 		end

 		if(flag_1==1 and flag_2==1)then
 			composer.setVariable("tA", timeAttack)
 			composer.setVariable("t", time)
	 		composer.gotoScene("library2")
	 	end

 		return true
 	end

 	function openBook_1( event )
 		audio.play(library_mouseClick)
 		for i=1, 5 do
 			if(bookOP_1[i].alpha == 1 or bookOP_CL_1[i].alpha == 1)then
 				return
 			end
 		end
 		for i=1, 6 do
 			if(bookOP_2[i].alpha == 1 or bookOP_CL_2[i].alpha == 1)then
 				return
 			end
 		end
 		bookOP_1[event.target.id1].alpha=1
 		if(bookOP_1[event.target.id1].id2 == "깨끗")then
 			local txt
 			timer.performWithDelay(0, function ()
				txt = display.newText("깨끗한 책이야!", display.contentCenterX + 180, display.contentCenterY -300, font)
	 			txt.size = 100
	 			txt:setFillColor(1, 0.185, 0.5)
	 			timer.performWithDelay(1000, function ()
	 				bookOP_1[event.target.id1]:addEventListener("tap", closeBook_1)end)
	 			end)
 			timer.performWithDelay(1000, function ()
 				txt.alpha=0
 			end)
 		end

 		for i=1, 3 do
 			cleaner[i]:addEventListener("touch", dragCleaner)
 		end

 		return true
 	end
 	function openBook_2( event )
 		audio.play(library_mouseClick)
 		for i=1, 5 do
 			if(bookOP_1[i].alpha == 1 or bookOP_CL_1[i].alpha == 1)then
 				return
 			end
 		end
 		for i=1, 6 do
 			if(bookOP_2[i].alpha == 1 or bookOP_CL_2[i].alpha == 1)then
 				return
 			end
 		end
 		bookOP_2[event.target.id1].alpha=1
 		if(bookOP_2[event.target.id1].id2 == "깨끗")then
 			local txt
 			timer.performWithDelay(0, function ()
				txt = display.newText("깨끗한 책이야!", display.contentCenterX + 180, display.contentCenterY -300, font)
	 			txt.size = 100
	 			txt:setFillColor(1, 0.185, 0.5)
	 			timer.performWithDelay(1000, function ()
	 				bookOP_2[event.target.id1]:addEventListener("tap", closeBook_2)end)
	 			end)
 			timer.performWithDelay(1000, function ()
 				txt.alpha=0
 			end)
 		end

 		for i=1, 3 do
 			cleaner[i]:addEventListener("touch", dragCleaner)
 		end

 		return true
 	end

 	for i=1, 5 do
 		bookDt_1[i]:addEventListener("tap", openBook_1)
 	end
 	for i=1, 6 do
 		bookDt_2[i]:addEventListener("tap", openBook_2)
 	end

	timeAttack = timer.performWithDelay(1000, counter, 91)

	sceneGroup:insert(bg)
	sceneGroup:insert(bookFinGroup)
	sceneGroup:insert(bookGroup)
	sceneGroup:insert(bookOPGroup)
	sceneGroup:insert(BOOKGROUP_dt)
	sceneGroup:insert(BOOKGROUP_cl)
	sceneGroup:insert(cleanerGroup)
	sceneGroup:insert(timerIMG)
	sceneGroup:insert(time)
	sceneGroup:insert(menu)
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