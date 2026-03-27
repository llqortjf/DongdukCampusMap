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

	local bg = display.newImage("image/UI/춘강 게임 UI/춘강게임_책꽂기배경.png", display.contentCenterX, display.contentCenterY)

	-- 효과음

	function effectPlay( )
		local effectChannel = audio.play("audio/뿅.mp3")
	end
	audio.play(middleSound)

	------- 메뉴 -------
	local menu = display.newImage("image/UI/일시정지 버튼.png", display.contentWidth*0.05, display.contentHeight*0.09)

 	function goMenu( event )
 		audio.pause(playBackgroundMusic)
 		audio.play(library_systemButton)
 		timer.pause(timeAttack)
 		composer.setVariable("tA", timeAttack)
 		composer.showOverlay('library_menu', {isModal = true})
 	end
	menu:addEventListener("tap", goMenu)
	menu:addEventListener( "touch", function() return true; end )

	-- 타이머 이미지
	local timerIMG = display.newImage("image/UI/춘강 게임 UI/춘강게임_제한시간.png", display.contentWidth*0.88, display.contentHeight*0.076)
	
	local timeAttack = composer.getVariable("tA")
	local time = composer.getVariable("t")

	local function counter( event )
 		time.text = time.text - 1

 		if(time.text == '10') then
 			time:setFillColor(1, 0.185, 0.5)
 		end

 		if(time.text == '-1') then
 			time.alpha = 0
 			if(csResult ~= 1) then
 				timer.cancel(timeAttack)
 				composer.gotoScene('library_fail')
 			end
 		end
 	end

	--책장 이미지 구현
	local shelfGroup = display.newGroup()
	local shelf={}

	for i=1, 2 do -- 책 꽂힐 때 책장 변경 위한 디스플레이
		if(i%2 == 1)then
			shelf[i]=display.newImage(shelfGroup, "image/UI/춘강 게임 UI/춘강게임_사과책장.png", display.contentCenterX-418,display.contentCenterY-35)
		else
			shelf[i]=display.newImage(shelfGroup, "image/UI/춘강 게임 UI/춘강게임_문학책장.png", display.contentCenterX+418,display.contentCenterY-31)				
		end
	end
	
	-- 꽂힌 책 이미지 구현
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
			bookFin_1[i][j]=display.newImage(bookFinGroup, "image/UI/춘강 게임 UI/책_원본/사과_"..i..j..".png")
			bookFin_1[i][j].x, bookFin_1[i][j].y=display.contentCenterX-418+250*(j-2), display.contentCenterY-55+250*(i-2)
		end
	end

	bookFin_1[1][2].alpha = 0 	bookFin_1[1][2].id1 = 1
	bookFin_1[1][3].alpha = 0 	bookFin_1[1][3].id1 = 2
	bookFin_1[2][3].alpha = 0 	bookFin_1[2][3].id1 = 3
	bookFin_1[3][1].alpha = 0 	bookFin_1[3][1].id1 = 4
	bookFin_1[3][3].alpha = 0 	bookFin_1[3][3].id1 = 5


	for i=1, 3 do
		for j=1, 3 do
			bookFin_2[i][j]=display.newImage(bookFinGroup, "image/UI/춘강 게임 UI/책_원본/문학_"..i..j..".png")
			bookFin_2[i][j].x, bookFin_2[i][j].y=display.contentCenterX+418+250*(j-2), display.contentCenterY-55+250*(i-2)
		end
	end
	bookFin_2[1][1].alpha = 0 	bookFin_2[1][1].id1 = 1
	bookFin_2[1][2].alpha = 0	bookFin_2[1][2].id1 = 2
	bookFin_2[2][1].alpha = 0	bookFin_2[2][1].id1 = 3
	bookFin_2[2][3].alpha = 0	bookFin_2[2][3].id1 = 4
	bookFin_2[3][2].alpha = 0	bookFin_2[3][2].id1 = 5
	bookFin_2[3][3].alpha = 0	bookFin_2[3][3].id1 = 6		

	-- 반납대 이미지
	local tb = display.newImage("image/UI/춘강 게임 UI/춘강게임_반납대.png", display.contentCenterX, display.contentCenterY+372)		

	--책 이미지 구현
	local bookGroup = display.newGroup()
	local book_1 = {}
	local book_2 = {}

	index_1=1
	for x=1, 3 do
		for y=1, 3 do
			cnt=0
			for i=1, 5 do
				if(bookFin_1[x][y].id1 ~= nil and cnt==0 and index_1==i)then
					cnt=cnt+1
					index_1=index_1+1
					book_1[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_원본/사과_"..x..y..".png")
					book_1[i].x,book_1[i].y=display.contentWidth*0.1+(i-1)*150,display.contentCenterY+430
					book_1[i].id1=i
				end
			end
		end
	end

		book_1[1].name="320.08 97커" --얼룩
		book_1[1].id2="얼룩"

		book_1[2].name="320.08 98겨" --먼지
		book_1[2].id2="먼지"

		book_1[3].name="320.08 99거" --깨끗
		book_1[3].id2="깨끗"

		book_1[4].name="320.08 99겨" --먼지
		book_1[4].id2="먼지"

		book_1[5].name="321.04 99가" --찢어짐
		book_1[5].id2="찢어짐"

	index_2=1
	for x=1, 3 do
		for y=1, 3 do
			cnt=0
			for i=1, 6 do
				if(bookFin_2[x][y].id1 ~= nil and cnt==0 and index_2==i)then
					cnt=cnt+1
					index_2=index_2+1
					book_2[i]=display.newImage(bookGroup, "image/UI/춘강 게임 UI/책_원본/문학_"..x..y..".png")
					book_2[i].x,book_2[i].y=display.contentWidth*0.5+(i-1)*150,display.contentCenterY+430
					book_2[i].id1=i
				end
			end
		end
	end
		book_2[1].name="811.6 박211ㄷeㅂ" -- 깨끗
		book_2[1].id2="깨끗"

		book_2[2].name="811.6 박211ㄷhㅂ" -- 얼룩
		book_2[2].id2="얼룩"

		book_2[3].name="813.6 구13ㅇ" -- 먼지
		book_2[3].id2="먼지"

		book_2[4].name="813.6 지24ㅅ" -- 찢어짐
		book_2[4].id2="찢어짐"

		book_2[5].name="813.6 신233ㄱe" --얼룩
		book_2[5].id2="얼룩"

		book_2[6].name="813.6 신234ㄱe" -- 찢어짐
		book_2[6].id2="찢어짐"

	local BOOKGROUP_cl = display.newGroup()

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
		BOOKGROUP_cl[i].x, BOOKGROUP_cl[i].y = display.contentCenterX +10 + 165 * (i-6), display.contentCenterY + 440
	end

	-- 책 드러내기 함수
	local function showBook_1( id1 )
		for i=1, 3 do
			for j=1, 3 do
				if bookFin_1[i][j].id1 == id1 then
					bookFin_1[i][j].alpha = 1
					return 1
				end
			end
		end
	end
	local function showBook_2( id1 )
		for i=1, 3 do
			for j=1, 3 do
				if bookFin_2[i][j].id1 == id1 then
					bookFin_2[i][j].alpha = 1
					return 1
				end
			end
		end
	end	

 	flag=0

	-- 책 드래그 함수
	local function dragBook( event )
 		if( event.phase == "began" ) then
 			display.getCurrentStage():setFocus( event.target )
 			event.target.isFocus = true
 			-- 드래그 시작할 때
 			event.target.initX = event.target.x
 			event.target.initY = event.target.y

 		elseif( event.phase == "moved" ) then

 			if ( event.target.isFocus ) then
 				-- 드래그 중일 때
 				event.target.x = event.xStart + event.xDelta
 				event.target.y = event.yStart + event.yDelta
 			end

 		elseif ( event.phase == "ended" or event.phase == "cancelled") then
 			if ( event.target.isFocus ) then
 				display.getCurrentStage():setFocus( nil )
 				event.target.isFocus = false
 				-- 드래그 끝났을 때

 				----------------------------------------
 				-- shelf 1 

 				-- 기본값 : 
 				-- x+50 > * > x-50
 				-- y+50 > * > y-50

 				-- 100 범위

 				-- x + >> 오른쪽, x - >> 왼쪽
 				-- y + >> 위쪽, y - >> 아래쪽
 				----------------------------------------
 				if(string.starts(event.target.name, "3"))then
 					-- position 1
 					if(event.target.id1 == 1)then
 						if(event.target.x>shelf[1].x-50 and event.target.x<shelf[1].x+50
 						and event.target.y>shelf[1].y-300 and event.target.y<shelf[1].y-200)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_1(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 2
 					elseif(event.target.id1 == 2)then
 						if(event.target.x>shelf[1].x+200 and event.target.x<shelf[1].x+300
 						and event.target.y>shelf[1].y-300 and event.target.y<shelf[1].y-200)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_1(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 3
 					elseif(event.target.id1 == 3)then
 						if(event.target.x>shelf[1].x+200 and event.target.x<shelf[1].x+300
 						and event.target.y>shelf[1].y-50 and event.target.y<shelf[1].y+50)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_1(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 4
 					elseif(event.target.id1 == 4)then
 						if(event.target.x>shelf[1].x-300 and event.target.x<shelf[1].x-200
 						and event.target.y>shelf[1].y+200 and event.target.y<shelf[1].y+300)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_1(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 5
 					elseif(event.target.id1 == 5)then
 						if(event.target.x>shelf[1].x+200 and event.target.x<shelf[1].x+300
 						and event.target.y>shelf[1].y+200 and event.target.y<shelf[1].y+300)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_1(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					end

 				----------------------------------------
 				-- shelf 2

 				-- 기본값 : 
 				-- x+50 > * > x-50
 				-- y+50 > * > y-50

 				-- 100 범위

 				-- x + >> 오른쪽, x - >> 왼쪽
 				-- y + >> 위쪽, y - >> 아래쪽
 				----------------------------------------
 				elseif(string.starts(event.target.name, "8"))then
 					-- position 1
 					if(event.target.id1 == 1)then
 						if(event.target.x>shelf[2].x-300 and event.target.x<shelf[2].x-200
 						and event.target.y>shelf[2].y-300 and event.target.y<shelf[2].y-200)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 2
 					elseif(event.target.id1 == 2)then
 						if(event.target.x>shelf[2].x-50 and event.target.x<shelf[2].x+50
 						and event.target.y>shelf[2].y-300 and event.target.y<shelf[2].y-200)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 3
 					elseif(event.target.id1 == 3)then
 						if(event.target.x>shelf[2].x-300 and event.target.x<shelf[2].x-200
 						and event.target.y>shelf[2].y-50 and event.target.y<shelf[2].y+50)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 4
 					elseif(event.target.id1 == 4)then
 						if(event.target.x>shelf[2].x+200 and event.target.x<shelf[2].x+300
 						and event.target.y>shelf[2].y-50 and event.target.y<shelf[2].y+50)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 5
 					elseif(event.target.id1 == 5)then
 						if(event.target.x>shelf[2].x-50 and event.target.x<shelf[2].x+50
 						and event.target.y>shelf[2].y+200 and event.target.y<shelf[2].y+300)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					-- position 6
 					elseif(event.target.id1 == 6)then
 						if(event.target.x>shelf[2].x+200 and event.target.x<shelf[2].x+300
 						and event.target.y>shelf[2].y+200 and event.target.y<shelf[2].y+300)then
 							display.remove(event.target)
 							audio.play(library_putBook)
 							flag = flag + showBook_2(event.target.id1)
 						else
	 						event.target.x = event.target.initX
 							event.target.y = event.target.initY
 						end
 					end
 					print(flag)
 				 	if(flag==11)then
			 			composer.gotoScene("library_end")
			 			timer.cancel(timeAttack)
			 			time.alpha=0
			 		end
 				end
 			else
 				display.getCurrentStage():setFocus( nil )
 				event.target.isFocus = false
 			end
	 	end
	 end

 	for i = 1, 5 do
 		book_1[i]:addEventListener("touch", dragBook)
 	end
 	for i = 1, 6 do
 		book_2[i]:addEventListener("touch", dragBook)
 	end

	sceneGroup:insert(bg)
	sceneGroup:insert(shelfGroup)
	sceneGroup:insert(bookFinGroup)
	sceneGroup:insert(tb)
	sceneGroup:insert(bookGroup)
	sceneGroup:insert(BOOKGROUP_cl)
	sceneGroup:insert(menu)
	sceneGroup:insert(timerIMG)
	sceneGroup:insert(time)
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