-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local success = audio.loadSound("BGM/성공.mp3")
local sound = audio.loadSound("BGM/백주년_게임.mp3")
local timeNumber
local chance

local ch = composer.getVariable("chan")
local tN = composer.getVariable("color_timeAttack")
print(tN)

if(ch == nil or ch == "/") then
	chance = 3
else
	chance = ch
	if(chance == 0) then
		composer.gotoScene("color_ending")
	end
end

if(tN == nil or tN == "/") then
	timeNumber = 45
else
	timeNumber = tN
end

function scene:create( event )
	local sceneGroup = self.view
	local randomA = {}
	-- 배경 ----------------------------------------------------------------------------------------------------
	local background = display.newImageRect("image/UI/디대 게임 UI.png", display.contentWidth, display.contentHeight)
 	background.x, background.y = display.contentWidth/2, display.contentHeight/2
	sceneGroup:insert(background)
	
	-- 색 -----------------------------------------------------------------------------------------------------------
	local colorGroup = {}
	local color = {}

	for i = 1, 5 do
		colorGroup[i] = display.newGroup()
		color[i] = {}
	end
	
	randomA[1] = math.random(8)
	for i = 1, 8 do
		if(i <= 4) then
			color[1][i] = display.newRoundedRect(display.contentWidth*0.268 + 270*i , display.contentHeight*0.37, 250, 250, 8)
		else
			color[1][i] = display.newRoundedRect(display.contentWidth*0.268 + 270*(i-4) , display.contentHeight*0.67, 250, 250, 8)
		end

		if(randomA[1] == i) then
			color[1][i]:setFillColor(0.83, 0.29, 0.5)
		else
			color[1][i]:setFillColor(1, 0.259, 0.525)

		end
		colorGroup[1]:insert(color[1][i])
	end
	colorGroup[1].alpha = 0
	sceneGroup:insert(colorGroup[1])

	randomA[2] = math.random(9)
	for i = 1, 9 do
		if(i <= 3) then
			color[2][i] = display.newRoundedRect(display.contentWidth*0.3 + 300*i , display.contentHeight*0.3, 220, 220, 7)
		elseif(i <= 6) then
			color[2][i] = display.newRoundedRect(display.contentWidth*0.3 + 300*(i-3) , display.contentHeight*0.52, 220, 220, 7)
		else
			color[2][i] = display.newRoundedRect(display.contentWidth*0.3 + 300*(i-6) , display.contentHeight*0.74, 220, 220, 7)
		end

		if(randomA[2] == i) then
			color[2][i]:setFillColor(0.51, 0.027, 0.078)
		else
			color[2][i]:setFillColor(0.588, 0.067, 0.117)

		end
		colorGroup[2]:insert(color[2][i])
	end
	colorGroup[2].alpha = 0
	sceneGroup:insert(colorGroup[2])

	randomA[3] = math.random(10)
	for i = 1, 10 do
		if(i <= 5) then
		    color[3][i] = display.newRoundedRect(display.contentWidth*0.25 + 240*i , display.contentHeight*0.37, 200, 200, 7)
        else
			color[3][i] = display.newRoundedRect(display.contentWidth*0.25 + 240*(i-5) , display.contentHeight*0.67, 200, 200, 7)
		end

		if(randomA[3] == i) then
			color[3][i]:setFillColor(0, 0.64, 1)
		else
			color[3][i]:setFillColor(0, 0.58, 1)

		end
		colorGroup[3]:insert(color[3][i])
	end
	colorGroup[3].alpha = 0
	sceneGroup:insert(colorGroup[3])

	randomA[4] = math.random(12)
	for i = 1, 12 do
		if(i <= 4) then
		    color[4][i] = display.newRoundedRect(display.contentWidth*0.27 + 270*i , display.contentHeight*0.3, 200, 200, 7)
		elseif(i <= 8) then
			color[4][i] = display.newRoundedRect(display.contentWidth*0.27 + 270*(i-4) , display.contentHeight*0.52, 200, 200, 7)
		else
			color[4][i] = display.newRoundedRect(display.contentWidth*0.27 + 270*(i-8) , display.contentHeight*0.74, 200, 200, 7)
		end

		if(randomA[4] == i) then
			color[4][i]:setFillColor(0.44, 0.675, 0.28)
		else
			color[4][i]:setFillColor(0.486, 0.675, 0.28)

		end
		colorGroup[4]:insert(color[4][i])
	end
	colorGroup[4].alpha = 0
	sceneGroup:insert(colorGroup[4])

	randomA[5] = math.random(15)
	for i = 1, 15 do
		if(i <= 5) then 
			color[5][i] = display.newRoundedRect(display.contentWidth*0.26 + 240*i , display.contentHeight*0.28, 180, 180, 6)
		elseif(i <= 10) then
			color[5][i] = display.newRoundedRect(display.contentWidth*0.26 + 240*(i-5) , display.contentHeight*0.52, 180, 180, 6)
		else
			color[5][i] = display.newRoundedRect(display.contentWidth*0.26 + 240*(i-10) , display.contentHeight*0.76, 180, 180, 6)
		end

		if(randomA[5] == i) then
			color[5][i]:setFillColor(0.514, 0.545, 0.541)
			
			-- 테스트할 때 정답 표시 용 코드
			--color[5][i]:setFillColor(0.2, 0.545, 0.541)
		else
			color[5][i]:setFillColor(0.514, 0.545, 0.522)

		end
		colorGroup[5]:insert(color[5][i])
	end
	colorGroup[5].alpha = 0
	sceneGroup:insert(colorGroup[5])

	-- ↓ 하트 ------------------------------------------------------------------------------------------------------
	local heartGroup = display.newGroup()

	local heart = display.newImage("image/UI/체력하트_회색.png")
	heart.x, heart.y = display.contentWidth*0.34, display.contentHeight*0.11
	sceneGroup:insert(heart)
	heartGroup:insert(heart)

	local colorHeart = {}
	colorHeart[1] = display.newImage("image/UI/체력하트_색깔.png")
	colorHeart[1].x, colorHeart[1].y = display.contentWidth*0.298, display.contentHeight*0.112
	sceneGroup:insert(colorHeart[1])
	heartGroup:insert(colorHeart[1])

	colorHeart[2] = display.newImage("image/UI/체력하트_색깔.png")
	colorHeart[2].x, colorHeart[2].y = display.contentWidth*0.339, display.contentHeight*0.112
	sceneGroup:insert(colorHeart[2])
	heartGroup:insert(colorHeart[2])

	colorHeart[3] = display.newImage("image/UI/체력하트_색깔.png")
	colorHeart[3].x, colorHeart[3].y = display.contentWidth*0.38, display.contentHeight*0.112
	sceneGroup:insert(colorHeart[3])
	heartGroup:insert(colorHeart[3])
	sceneGroup:insert(heartGroup)
	heartGroup.alpha = 0

	if(chance == 1) then
		colorHeart[2].alpha = 0
		colorHeart[3].alpha = 0
	elseif(chance == 2) then
		colorHeart[3].alpha = 0
	elseif(chance == 0) then
		colorHeart[1].alpha = 0
		colorHeart[2].alpha = 0
		colorHeart[3].alpha = 0
		audio.pause(sound,{channel = 1})
		composer.gotoScene("color_ending")
		
	end

	-- ↓ 점수 ----------------------------------------------------------------------------------------------------
	local score = display.newText(0, display.contentWidth*0.17, display.contentHeight*0.909, font)
	score.size = 160

	score:setFillColor(0)
	score.alpha = 1
	sceneGroup:insert(score)

	
	-- ↓ 게임------------------------------------------------------------------------------------------------
	local turn = 1
	colorGroup[turn].alpha = 0

	local function wrongColor( event ) -- <- 오답------------------------
		chance = chance -1
		composer.setVariable("chan", chance)
		composer.setVariable("color_timeAttack", timeNumber)
		
		composer.gotoScene("color_reset")
	end

	for i = 1, 5 do
		for k = 1, #color[i] do
			if(k ~= randomA[i]) then
				color[i][k]:addEventListener("tap", wrongColor)
			end
		
		end
	end
	
	local function tapColor( event ) -- <- 정답-----------------------
		score.text = score.text + 1
		audio.play(success, {channel = 2})

		if(score.text == '5') then
			score.text = "성공!"
			audio.pause(sound,{channel = 1})
			composer.gotoScene("color_winEnding")
		end

		colorGroup[turn].alpha = 0
		turn = turn + 1
		
		if(turn < 6) then
			colorGroup[turn].alpha = 1
		end
	end

	for i = 1, 5 do
		color[i][randomA[i]]:addEventListener("tap", tapColor)
	end
	-- ↑ 게임------------------------------------------------------------------------------------------------

	-- ↓ 제한시간 --------------------------------------------------------------------------------------------
	local time = display.newText(timeNumber, display.contentWidth*0.945, display.contentHeight*0.125, font)
 	time.size = 100
 	time:setFillColor(100)
 	time.alpha = 1

 	sceneGroup:insert(time)

	local function counter( event )
		timeNumber = timeNumber - 1
		time.text = timeNumber

		if( time.text == '10') then
			time:setFillColor(1,0,0)
		end

		if(time.text == '-1') then
			time.alpha = 0

			if(score.text ~= '성공!') then
				score.text = "실패"
				audio.pause(sound,{channel = 1})
				composer.gotoScene("color_ending")
			end
		end
	end

	local color_timeAttack = timer.performWithDelay(1000, counter, 46)
	timer.pause(color_timeAttack)

	-- ↑ 제한시간 --------------------------------------------------------------------------------------------

	-- ↓ 시스템창 ----------------------------------------------------------------------------------------------------
	local system = display.newGroup()

	local backgroundS = display.newImage("image/UI/시스템창.png")
 	backgroundS.x, backgroundS.y = display.contentWidth*0.618, display.contentHeight*0.5
	sceneGroup:insert(backgroundS)
	
    local start = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png")
    start.x, start.y = display.contentWidth*0.9, display.contentHeight*0.23
    sceneGroup:insert(start)

	local explain = display.newText("MISSION: 색 구분하기\n\n디자이너의 덕목 중 하나인 눈썰미!\n오브젝트들 중 RGB값이 미세하게 다른 색상 하나를 구분해 골라보자.\n\n창을 닫는 순간부터 시작!\n\n(제한시간 45초 / 5회 연속 정답 시 성공 / 도전기회 3회)",
	 display.contentWidth*0.618, display.contentHeight*0.54, font
	)
	explain.size = 65

	local mess = display.newText("시스템 메세지", display.contentWidth*0.618, display.contentHeight*0.23, font)
	mess.size = 75
	mess:setFillColor(100)
	explain:setFillColor(1, 0.185, 0.5)

	sceneGroup:insert(explain)
	sceneGroup:insert(mess)

	system:insert(backgroundS)
	system:insert(start)
	system:insert(explain)
	system:insert(mess)


	-- ↓ 메뉴 ------------------------------------------------------------------------------------------------
	local setting = display.newImage("image/UI/일시정지 버튼.png")
	setting.x, setting.y = display.contentWidth*0.05, display.contentHeight*0.08
	setting.alpha = 0
	sceneGroup:insert(setting)

	if(ch ~= nil) then
		system.alpha = 0
		heartGroup.alpha = 1
		colorGroup[turn].alpha = 1
		setting.alpha = 1
		--audio.pause(sound)
		timer.resume(color_timeAttack)
	end

	local function st( event )
		system.alpha = 0
		heartGroup.alpha = 1
		colorGroup[1].alpha = 1
		setting.alpha = 1
		timer.resume(color_timeAttack)
	end
	start:addEventListener("tap", st)
	
	function setting:tap( event )
		timer.pause(color_timeAttack)
		composer.setVariable("color_timeAttack", color_timeAttack)
		composer.showOverlay("color_setting", {isModal = true})
		audio.pause(sound)
	end
	setting:addEventListener("tap", setting)

	sceneGroup:insert(setting)
	-- ↑ 메뉴 ------------------------------------------------------------------------------------------------
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	

	if phase == "will" then
		-- Called when the scene is still off screen and is about to move on screen
	elseif phase == "did" then
		audio.play(sound,{channel = 1, loops = -1})
		--composer.removeScene("game")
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
		timer.cancelAll()
		--local color_hide_timer = timer.performWithDelay(10, function()
		--	composer.removeScene("color_game")
		--end)
		
		-- Called when the scene is on screen and is about to move off screen
		--
		-- INSERT code here to pause the scene
		-- e.g. stop timers, stop animation, unload sounds, etc.)
	elseif phase == "did" then
		audio.pause(sound,{channel = 1})
		composer.removeScene("color_game")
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