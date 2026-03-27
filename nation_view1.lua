-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

local sound = audio.loadSound("BGM/숭인관_게임.mp3")
local success = audio.loadSound("BGM/성공.mp3")

function scene:create( event )
	local sceneGroup = self.view
	
	local background = display.newImageRect("image/UI/숭인관게임 UI/국기게임_UI배경.png", display.contentWidth, display.contentHeight)
 	background.x, background.y = display.contentWidth/2, display.contentHeight/2
	sceneGroup:insert(background)

	-- ↓ 국기 ------------------------------------------------------------------------------------------------------
   	local country = {}
	local countryGroup = {}
	local randomA = {}

   	for i = 1, 5 do
		country[i] = {}
		countryGroup[i] = display.newGroup()
   	end

	local num = 0
	for j = 1, 5 do
		randomA[j] = math.random(4)

   		for i = 1, 4 do
			if(randomA[j] == i) then
   				country[j][i] = display.newImageRect("image/UI/숭인관게임 UI/"..j.."_정답.png", 270, 200)
			elseif(i > randomA[j]) then
				num = i - 1
				country[j][i] = display.newImageRect("image/UI/숭인관게임 UI/"..j.."_"..num..".png", 270, 200)
			else
				country[j][i] = display.newImageRect("image/UI/숭인관게임 UI/"..j.."_"..i..".png", 270, 200)
			end

   			country[j][i].x, country[j][i].y = display.contentWidth*0.05 + 350*i, display.contentHeight*0.658
			countryGroup[j]:insert(country[j][i])
		end
		countryGroup[j].alpha = 0
		sceneGroup:insert(countryGroup[j])
	end

	-- ↓ 문제 ------------------------------------------------------------------------------------------------------
	local word = {}

	word[1] = display.newText("Guten Tag", display.contentWidth*0.5, display.contentHeight*0.37, font)

	word[2] = display.newImage("image/UI/숭인관게임 UI/국기게임_중국어글자.png")
	word[2].x, word[2].y = display.contentWidth*0.5, display.contentHeight*0.37

	word[3] = display.newText("Bonjour", display.contentWidth*0.5, display.contentHeight*0.37, font)

	word[4] = display.newImage("image/UI/숭인관게임 UI/국기게임_일본어글자.png")
	word[4].x, word[4].y = display.contentWidth*0.5, display.contentHeight*0.37

	word[5] = display.newImage("image/UI/숭인관게임 UI/국기게임_한국어글자.png")
	word[5].x, word[5].y = display.contentWidth*0.5, display.contentHeight*0.37

	word[1].size = 220
	word[3].size = 220
	word[1]:setFillColor(0)
	word[3]:setFillColor(0)

	for i = 1, 5 do
		word[i].alpha = 0
		sceneGroup:insert(word[i])
	end

	-- ↓ 힌트 ------------------------------------------------------------------------------------------------------
	local hint = {}

	hint[1] = display.newText("Hint : 맥주", display.contentWidth*0.5, display.contentHeight*0.23, font)
	hint[2] = display.newText("Hint : 밥 먹었냐", display.contentWidth*0.5, display.contentHeight*0.23, font)
	hint[3] = display.newText("Hint : 빵", display.contentWidth*0.5, display.contentHeight*0.23, font)
	hint[4] = display.newText("Hint : 온천", display.contentWidth*0.5, display.contentHeight*0.23, font)
	hint[5] = display.newText("Hint : 순서를 잘 봐", display.contentWidth*0.5, display.contentHeight*0.23, font)

	for i = 1, 5 do
		hint[i].size = 100
		hint[i]:setFillColor(1, 0.185, 0.5)
		hint[i].alpha = 0
		sceneGroup:insert(hint[i])
	end

	-- ↓ 하트 ------------------------------------------------------------------------------------------------------
	local heartGroup = display.newGroup()
	local chance = 3

	local heart = display.newImage("image/UI/체력하트_회색.png")
	heart.x, heart.y = display.contentWidth*0.16, display.contentHeight*0.075
	sceneGroup:insert(heart)
	heartGroup:insert(heart)

	local countryHeart = {}
	countryHeart[1] = display.newImage("image/UI/체력하트_색깔.png")
	countryHeart[1].x, countryHeart[1].y = display.contentWidth*0.118, display.contentHeight*0.076
	sceneGroup:insert(countryHeart[1])
	heartGroup:insert(countryHeart[1])

	countryHeart[2] = display.newImage("image/UI/체력하트_색깔.png")
	countryHeart[2].x, countryHeart[2].y = display.contentWidth*0.159, display.contentHeight*0.076
	sceneGroup:insert(countryHeart[2])
	heartGroup:insert(countryHeart[2])

	countryHeart[3] = display.newImage("image/UI/체력하트_색깔.png")
	countryHeart[3].x, countryHeart[3].y = display.contentWidth*0.201, display.contentHeight*0.076
	sceneGroup:insert(countryHeart[3])
	heartGroup:insert(countryHeart[3])
	sceneGroup:insert(heartGroup)
	heartGroup.alpha = 0

	
	-- ↓ 점수 ----------------------------------------------------------------------------------------------------
	local score = display.newText(0, display.contentWidth*0.17, display.contentHeight*0.909, font)
	score.size = 160

	score:setFillColor(0)
	score.alpha = 1
	sceneGroup:insert(score)

	-- ↓ 게임------------------------------------------------------------------------------------------------
	local turn = 1
	
	word[turn].alpha = 1

	local function wrongCountry( event ) -- <- 오답------------------------
		chance = chance -1
	
		if(chance == 1) then
			countryHeart[2].alpha = 0
			countryHeart[3].alpha = 0
		elseif(chance == 2) then
			countryHeart[3].alpha = 0
		elseif(chance == 0) then
			countryHeart[1].alpha = 0
			countryHeart[2].alpha = 0
			countryHeart[3].alpha = 0

			audio.play(lose, {channel = 3})
			composer.gotoScene("nation_ending")
		end
		
		hint[turn].alpha = 1

	end

	for j = 1, 5 do
		for i = 1, 4 do
			if(i ~= randomA[j]) then
				country[j][i]:addEventListener("tap", wrongCountry)
			end
		
		end
	end
	
	local function tapCountry( event ) -- <- 정답-----------------------
		audio.play(success, {channel = 2})
		score.text = score.text + 1

		if(score.text == '5') then
			score.text = "성공!"
			audio.pause(sound, {channel = 1})
			composer.gotoScene("nation_winEnding")
		end

		countryGroup[turn].alpha = 0
		word[turn].alpha = 0
		hint[turn].alpha = 0
		turn = turn + 1
		
		if(turn < 6) then
			countryGroup[turn].alpha = 1
			word[turn].alpha = 1
		end
	end

	for j = 1, 5 do
		for i = 1, 4 do
			if(i == randomA[j])then
				country[j][i]:addEventListener("tap", tapCountry)
			end
		end
	end
	-- ↑ 게임------------------------------------------------------------------------------------------------

	-- ↓ 제한시간 --------------------------------------------------------------------------------------------
	local time = display.newText(30, display.contentWidth*0.93, display.contentHeight*0.11, font)
 	time.size = 120
 	time:setFillColor(0)
 	time.alpha = 1

 	sceneGroup:insert(time)

	local function counter( event )
		time.text = time.text - 1

		if( time.text == '10') then
			time:setFillColor(1,0,0)
		end

		if(time.text == '-1') then
			time.alpha = 0

			if(score.text ~= '성공!') then
				score.text = "실패"
				audio.play(lose, {channel = 3})
				composer.gotoScene("nation_ending")
			end
		end
	end

	local nation_timeAttack = timer.performWithDelay(1000, counter, 31)
	timer.pause(nation_timeAttack)

	-- ↑ 제한시간 --------------------------------------------------------------------------------------------

	-- ↓ 시스템창 ----------------------------------------------------------------------------------------------------
	local system = display.newGroup()

	local backgroundS = display.newImage("image/UI/시스템창.png")
 	backgroundS.x, backgroundS.y = display.contentWidth*0.5, display.contentHeight*0.5
	sceneGroup:insert(backgroundS)
	
    local start = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png")
    start.x, start.y = display.contentWidth*0.78, display.contentHeight*0.23
    sceneGroup:insert(start)

	local explain = display.newText("MISSION: 국가별 인사말 맞추기\n\n글로벌 시대를 선도하는 문화세계인이 되려면 소통은 필수!\n화면에 나타나는 인삿말과 해당 국가의 국기를 맞춰보자.\n\n창을 닫는 순간부터 시작!\n\n(제한시간 30초 / 총 5문제 / 도전기회 3회)",
	 display.contentWidth*0.5, display.contentHeight*0.54, font
	)
	explain.size = 65

	local mess = display.newText("시스템 메세지", display.contentWidth*0.5, display.contentHeight*0.23, font)
	mess.size = 75
	mess:setFillColor(100)
	explain:setFillColor(1, 0.185, 0.5)

	sceneGroup:insert(explain)
	sceneGroup:insert(mess)

	system:insert(backgroundS)
	system:insert(start)
	system:insert(explain)
	system:insert(mess)

	
	-- ↑ 시스템창 --------------------------------------------------------------------------------------------

	-- ↓ 메뉴 ------------------------------------------------------------------------------------------------
	local setting = display.newImage("image/UI/일시정지 버튼.png")
	setting.x, setting.y = display.contentWidth*0.05, display.contentHeight*0.08
	setting.alpha = 0
	sceneGroup:insert(setting)

	local function st( event )
		system.alpha = 0
		heartGroup.alpha = 1
		countryGroup[1].alpha = 1
		setting.alpha = 1
		countryGroup[1].alpha = 1
		timer.resume(nation_timeAttack)
	end
	start:addEventListener("tap", st)

	function setting:tap( event )
		timer.pause(nation_timeAttack)
		composer.setVariable("nation_timeAttack", nation_timeAttack)
		composer.showOverlay("nation_setting", {isModal = true})
		audio.pause(sound, {channel = 1})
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
		audio.pause(sound, {channel = 1})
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