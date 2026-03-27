-- 대사 함수 -----------------------------------------------
local index = 1 -- 대화 인덱스
local ScriptData = nill -- 대화가 처음인지 구분
local isEffecting = false
local scriptName = ""
local composer = require( "composer" )
scriptIndex = 0
local scene = composer.newScene()

local function nextScript ( scriptName, scriptIndex, isSkip )
	local StatusData = jsonParse("json/status.json") -- 스탯
	if (scriptIndex == 1 ) then
	
	-- 그룹화
	scriptGroup = display.newGroup()
	-- 스킵버튼이랑 설정버튼 임시 그룹 (변경가능
	scriptUIGroup = display.newGroup()
	-- 스킵버튼 누르면 열리는 창
	scriptSkipGroup = display.newGroup()
	
	scriptMoveGroup = display.newGroup()

	-- 초상화
	mainSpeaker = display.newImage( "image/캐릭터전신/주인공 SD 전신_기본.png")--, display.contentWidth*0.85, display.contentHeight*0.4)
	mainSpeaker.x, mainSpeaker.y = display.contentWidth*0.75, display.contentHeight*0.65
	subSpeaker = display.newImage( "image/캐릭터전신/고양이 SD 전신_기본.png")--, display.contentWidth*0.15, display.contentHeight*0.4)
	subSpeaker.x, subSpeaker.y = display.contentWidth*0.25, display.contentHeight*0.65
	mainSpeaker.alpha = 0
	subSpeaker.alpha = 0
	-- 대화창
	scriptPanel = display.newImageRect( "image/UI/대화UI/대화창UI.png", display.contentWidth, display.contentHeight)
	scriptPanel.x, scriptPanel.y = display.contentWidth / 2, display.contentHeight / 2
	scriptPanel.alpha = 0
	-- 내용
	scriptContent = display.newEmbossedText( "", scriptPanel.x + 60, scriptPanel.y + 370, scriptPanel.contentWidth * 0.8, scriptPanel.contentHeight * 0.15, font)
	scriptContent.size = 80
	local color = 
	{
		highlight = { r=1, g=1, b=1 },
		shadow = { r=0.5, g=0.5, b=0.5 }
	}
	scriptContent:setFillColor(1)
	scriptContent:setEmbossColor( color )
	scriptContent.alpha = 0
	-- 이름
			
	local options = 
	{
		text = "The quick brown fox jumped over the lazy dog,", 
		x = scriptPanel.x * 0.39,
		y = scriptPanel.y + 620,
		width = scriptPanel.contentWidth * 0.95,
		height = scriptPanel.contentHeight * 0.8,
		font = font,   
		align = "center"  -- Alignment parameter
	}
	name = display.newText(options)
	name.size = 60
	name:setFillColor(1, 0.185, 0.5)
	name.alpha = 0

	-- UI -----------------------------------------------------------------------------
	staminaPanel = display.newImage( "image/UI/메인UI/메인UI_하트박스.png")
	staminaPanel.x, staminaPanel.y = display.contentWidth * 0.1, display.contentHeight * 0.08
	staminaPanel.alpha = 0
	stamina = {}
	for i = 1, 3 do
		stamina[i] = display.newImage( "image/UI/메인UI/메인UI_하트색깔.png")
		stamina[i].x, stamina[i].y = display.contentWidth * 0.0175 + i * 79, display.contentHeight * 0.0815
		stamina[i].alpha = 0
	end

	skipButton = display.newImage( "image/UI/대화UI/대화창UI_스킵버튼.png")
	--skipButton.x, skipButton.y = display.contentWidth * 0.1, display.contentHeight * 0.1
	skipButton.x, skipButton.y = staminaPanel.x + 290, staminaPanel.y
	skipButton.alpha = 0

	menuButton = display.newImage( "image/UI/대화UI/대화창UI_메뉴.png")
	menuButton.x, menuButton.y = display.contentWidth * 0.94, display.contentHeight * 0.1
	menuButton.alpha = 0

	

	-- SKIP 기능
	skipCheckPanel = display.newImage( "image/UI/선택UI/선택UI_박스.png")
	skipCheckPanel.x, skipCheckPanel.y = display.contentCenterX, display.contentCenterY
	skipCheckPanel.alpha = 0

	skipCheckText = display.newText( "스킵하시겠습니까?", display.contentCenterX, display.contentCenterY - 100, font)
	skipCheckText.size = 100
	skipCheckText:setFillColor(0)
	skipCheckText.alpha = 0

	skipCheckYes = display.newImage( "image/UI/선택UI/선택UI_예.png")
	skipCheckYes.x, skipCheckYes.y = display.contentCenterX - 180, display.contentCenterY + 40
	skipCheckYes.alpha = 0

	skipCheckNo = display.newImage( "image/UI/선택UI/선택UI_아니오.png")
	skipCheckNo.x, skipCheckNo.y = display.contentCenterX + 180, display.contentCenterY + 40
	skipCheckNo:setFillColor( 0.8, 0.3 )
	skipCheckNo.alpha = 0

	nextButton = display.newImage("image/UI/대화UI/대화창UI_화살표.png")
	nextButton.x, nextButton.y = display.contentWidth * 0.9, display.contentHeight * 0.75
	nextButton.alpha = 0

	previousButton = display.newImage("image/UI/대화UI/대화창UI_화살표_반대.png")
	previousButton.x, previousButton.y = display.contentWidth * 0.82, display.contentHeight * 0.75
	previousButton.alpha = 0
end

	function scriptBegin()
		print("오브젝트 디스플레이")
		for i = 1, StatusData.stamina do
			stamina[i].alpha = 1
		end
		scriptPanel.alpha = 1
		name.alpha = 1
		scriptContent.alpha = 1
		staminaPanel.alpha = 1
		nextButton.alpha = 1
		previousButton.alpha = 1


		isSkipping = false
		scriptSkipGroup.alpha = 0
		rightBeforeNo = false
		isSkipUI = false

		
	end
	--scriptBegin()


	-- 처음 함수 실행 시, json파일 읽음
	if ( ScriptData == nil ) then
		-- 각 씬에서 적절한 json이름 매개변수로 넘겨줄 필요有
		print("대사 시작")
		ScriptData = jsonParse("json/script/" .. scriptName .. ".json") -- 대사
		StatusData = jsonParse("json/status.json") -- 스탯
		composer.setVariable("ScriptData", ScriptData)
		composer.showOverlay("scriptMoveBtn")
		
		scriptIndex = 1
		scriptBegin()
	end
		-- ↓ 씬 정리 ------------------------------------------------------------------------------
	------------------------------------------------------------------------------------------
	scriptGroup:insert(subSpeaker)
	scriptGroup:insert(mainSpeaker)
	scriptGroup:insert(scriptPanel)
	scriptGroup:insert(name)
	scriptGroup:insert(scriptContent)

	scriptUIGroup:insert(staminaPanel)
	for i = 1, 3 do
		scriptUIGroup:insert(stamina[i])
	end
	scriptUIGroup:insert(skipButton)
	scriptUIGroup:insert(menuButton)
--[[
	scriptSkipGroup:insert(skipCheckPanel)
	scriptSkipGroup:insert(skipCheckText)
	scriptSkipGroup:insert(skipCheckYes)
	scriptSkipGroup:insert(skipCheckNo)
	
	scriptMoveGroup:insert(nextButton)
	scriptMoveGroup:insert(previousButton)
	]]
	--scriptMoveGroup:insert(nextButton)
	--scriptMoveGroup:insert(previousButton)

	skipCheckPanel.alpha = 0
	skipCheckText.alpha = 0
	skipCheckYes.alpha = 0
	skipCheckNo.alpha = 0
	------------------------------------------------------------------------------------------
	-- ↑ 씬 정리 ------------------------------------------------------------------------------

	------------------------------------------------------------
	-- -----------------------------------------



	composer.setVariable("scriptIndex", scriptIndex)
	-- 대화 끝내기 ---------------------------------------------
	
	if (scriptIndex > #ScriptData) then
		scriptIndex = 1
		ScriptData = nil
		print("대화 종료")
		display.remove( scriptGroup )
		display.remove( scriptUIGroup )
		display.remove( scriptSkipGroup )
		display.remove(scriptMoveGroup)

		composer.removeScene('scriptManager')
		scriptPanel.alpha = 0
		mainSpeaker.alpha = 0
		subSpeaker.alpha = 0
		nextButton.alpha = 0
		previousButton.alpha = 0
		
		composer.hideOverlay("scriptSkip")
		composer.hideOverlay("scriptMoveBtn")
		composer.setVariable("isScriptEnd", true)
		
		composer.setVariable("scriptEnd", scriptName)
		return
	else
		composer.setVariable("isScriptEnd", false)
	end

	if (scriptIndex == #ScriptData) then
		print(scriptIndex)
		skipButton.alpha = 0
		return
	else
		skipButton.alpha = 1
	end
	--------------------------------------------------------
	if (scriptIndex <= #ScriptData) then
	-- 초상화 판별
	if (ScriptData[scriptIndex].portrait ~= nil) then
		scriptPanel.alpha = 1
		nextButton.alpha = 1
		previousButton.alpha = 1
		if (ScriptData[scriptIndex].speaker == "@@") then --임시이름 이름 입력이 된다면 변수에 이름을 담을 것
			mainSpeaker.alpha = 1
			mainSpeaker:setFillColor( 1, 1, 1, 1 ) 
			mainSpeaker.fill = {
				type = "image",
				filename = ScriptData[scriptIndex].portrait
			}
			if (subSpeaker.alpha ~= 0) then
				subSpeaker:setFillColor( 0.5 )
			end
		else
			subSpeaker.alpha = 1
			subSpeaker:setFillColor( 0.5 ) 
			subSpeaker.fill = {
				type = "image",
				filename = ScriptData[scriptIndex].portrait
			}
			if (mainSpeaker.alpha ~= 0) then
				mainSpeaker:setFillColor( 0.5 )
			end

		end
	else -- 초상화가 없음
		mainSpeaker:setFillColor( 0.5 ) 
		subSpeaker:setFillColor( 0.5 ) 
	end

	

	-- 이름 판별
	if (ScriptData[scriptIndex].speaker ~= nil) then
		StatusData = jsonParse("json/status.json") -- 이름 새로 정해지는거 표시
		-- 플레이어 인지 이름 판별하여 플레이어라면 json파일 파싱해서 처리 
		tmpName = ScriptData[scriptIndex].speaker
		if (tmpName == "@@") then
			name.text = StatusData.userName
		else
			name.text = tmpName
		end
		name.alpha = 1
	else
		name.alpha = 0
	end

	-- 내용 ------------------------------
	scriptString = ""
	for i = 1, #ScriptData[scriptIndex].text do
		local tmpString = ""
		if (ScriptData[scriptIndex].text[i] == "@@") then
			tmpString = StatusData.userName
		else
			tmpString = ScriptData[scriptIndex].text[i]
		end
		scriptString = scriptString .. tmpString
	end

	tapWhileEffecting = false
	-- 한글자씩 애니메이션 -------------------------
	effectIndex = 1
	function typeEffect ( event )
		if (isSkip == true) then
			return
		end
		scriptContent.alpha = 1
		--print("실행중") -- 무한 루프 방지 코드
		if (effectIndex == 1) then -- 이펙트 애니메이션 활성화.
			isEffecting = true
			composer.setVariable("isEffecting", true)
		end

		-- 타이머 종료 조건. i가 문자열의 바이트수보다 더 길어지면 종료
		if (effectIndex > string.len(scriptString)) then
			composer.setVariable("isEffecting", false)
			timer.cancel( tm )
			return
		end

		-- 이펙트 도중 터치하면 대사를 전부 보여주기
		tapWhileEffecting = composer.getVariable("tapWhileEffecting")
		if (tapWhileEffecting == true) then
			composer.setVariable("isEffecting", false)
			scriptContent.text = scriptString
			timer.cancel(tm)
			return
		end

		-- 한글인지 확인해서 한글이라면 문자열 조건 다르게
		if (string.byte(scriptString, effectIndex) > 127) then
			scriptContent.text = scriptString:sub(1, effectIndex + 2)
			effectIndex = effectIndex + 2
		else
			scriptContent.text = scriptString:sub(1, effectIndex)
		end
		-- 확인용
		--print(content.text)
		-- 인덱스
		effectIndex = effectIndex + 1
	end


	--- 스킵이벤트 ----------------------
	function skipCheck ( event )
		-- 스킵하시겠습니까 창 띄우기
		skipCheckPanel.alpha = 1
		skipCheckText.alpha = 1
		skipCheckYes.alpha = 1
		skipCheckNo.alpha = 1
		print(scriptIndex)
		composer.setVariable("scriptIndex", scriptIndex)
		composer.setVariable("ScriptData", ScriptData)
		composer.showOverlay("scriptSkip")

		--local result = timer.pause(tm)
	end
	skipButton:addEventListener("tap", skipCheck)

	local function skipNo (event)
		skipCheckPanel.alpha = 0
		skipCheckText.alpha = 0
		skipCheckYes.alpha = 0
		skipCheckNo.alpha = 0
		--local result = timer.resume(tm)

	end
	skipCheckNo:addEventListener("tap", skipNo)

	local function skipYes (event)
		isSkipping = true
		skipCheckPanel.alpha = 0
		skipCheckText.alpha = 0
		skipCheckYes.alpha = 0
		skipCheckNo.alpha = 0
		local result = timer.pause( tm )
	end
	skipCheckYes:addEventListener("tap", skipYes)

	function typeEffectStart( event )
		typeEffect()
	end
	-- 스킵버튼 누를 때랑, 아니오 누를 때 대화 애니메이션 시작 안되게 하기
	
	if (isSkip == true) then
		scriptContent.text = scriptString
		print("스킵완료확인용")
	else
		tm = timer.performWithDelay(60, typeEffectStart, -1)
		print("글씨 애니메이션")
		
	end
end
end


function scene:create( event )
	local sceneGroup = self.view
	
	-- Called when the scene's view does not exist.
	local background = display.newRect( display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight )
	background:setFillColor( 1 )	-- white
	
	-- all objects must be added to group (e.g. self.view)
	sceneGroup:insert(subSpeaker)
	sceneGroup:insert(mainSpeaker)
	sceneGroup:insert(scriptPanel)
	sceneGroup:insert(name)
	sceneGroup:insert(scriptContent)

	sceneGroup:insert(staminaPanel)
	for i = 1, 3 do
		sceneGroup:insert(stamina[i])
	end
	sceneGroup:insert(skipButton)
	sceneGroup:insert(menuButton)

	sceneGroup:insert(skipCheckPanel)
	sceneGroup:insert(skipCheckText)
	sceneGroup:insert(skipCheckYes)
	sceneGroup:insert(skipCheckNo)
	sceneGroup:insert(nextButton)
	sceneGroup:insert(previousButton)

	--nextButton.alpha = 0.5
	--previousButton.alpha = 0.5
	-- all objects must be added to group (e.g. self.view)
    
    function background:tab ( event )
		print("배경이 터치")
	end
	background:addEventListener("tap", background)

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
		nextButton.alpha = 0
	previousButton.alpha = 0
	scriptPanel.alpha = 0
	staminaPanel.alpha = 0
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


return nextScript

