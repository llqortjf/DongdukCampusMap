-----------------------------------------------------------------------------------------
--
-- medicine_game.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view
    
----- ↓ menu -----------------------------------------------------------------------------

    local menu = display.newImageRect("image/UI/일시정지 버튼.png",100,100)
    menu.x, menu.y = display.contentWidth*0.05, display.contentHeight*0.1

    local function tapMenu( event )
        composer.showOverlay('medecine_menu')
        audio.pause(backSound)
        audio.play(clickSound)
    end
    menu:addEventListener("tap",tapMenu)

-----------------------------------------------------------------------------------------

----- ↓ change image  -------------------------------------------------------------------
    local image1 = {type="image", filename = "image/UI/컴과 게임 UI/컴과게임_성공솜솜.png"}
    local image2 = {type="image", filename = "image/UI/컴과 게임 UI/컴과게임_실패솜솜.png"}
-----------------------------------------------------------------------------------------
  
----- ↓ background ----------------------------------------------------------------------

    local background = display.newImageRect("image/UI/약학 게임 UI/약학게임_UI배경.png",display.contentWidth, display.contentHeight)
        background.x, background.y = display.contentWidth/2, display.contentHeight/2
    
    local made = display.newImageRect ("image/UI/약학 게임 UI/약학게임_약봉투.png", 450,400)
        made.x, made.y = display.contentWidth*0.5, display.contentHeight*0.78
    
    local somsom = display.newImageRect("image/UI/컴과 게임 UI/컴과게임_솜솜.png", 250,350)
        somsom.x, somsom.y = display.contentWidth*0.83, display.contentHeight*0.83
    
    local resetB = display.newImageRect("image/UI/약학 게임 UI/약학게임_리셋.png", 150, 150)
        resetB.x, resetB.y = display.contentWidth*0.3, display.contentHeight*0.89
    
    local select = display.newImageRect("image/UI/약학 게임 UI/약학게임_완성.png",200,150)
        select.x, select.y = display.contentWidth*0.7, display.contentHeight*0.89
  
-----------------------------------------------------------------------------------------

----- ↓ request / round(value) ----------------------------------------------------------

    local round = 0

    local requestGroup = display.newGroup()
  --  local request = display.newImageRect("img/시스템창.png", 1300, 200 )
   --     request.x, request.y = display.contentWidth*0.48, display.contentHeight*0.13

    local text1 = "기침과 콧물이 멈추질 않아! 코로나 아니야!!"
    text1 = display.newText(text1,display.contentWidth*0.44, display.contentHeight*0.05,font)
    text1.size = 70
    text1:setFillColor(1)
    requestGroup:insert(text1)
    text1.alpha = 0

    local text2 = "생리 이틀째야. 어지러워.."
    text2 = display.newText(text2,display.contentWidth*0.37, display.contentHeight*0.05,font)
    text2.size = 70
    text2:setFillColor(1)
    requestGroup:insert(text2)
    text2.alpha = 0

    local text3 = "3일을 밤샜더니 너무 힘들어..."
    text3 = display.newText(text3,display.contentWidth*0.38, display.contentHeight*0.05,font)
    text3.size = 70
    text3:setFillColor(1)
    requestGroup:insert(text3)
    text3.alpha = 0

    local function roundCheck ()
        if (round == 1) then
            text1.alpha = 1
        elseif (round == 2) then
            text1.alpha = 0
            text2.alpha = 1
        elseif (round == 3) then
            text2.alpha = 0
            text3.alpha = 1
        end
    end
    
-----------------------------------------------------------------------------------------

----- ↓ system Message ------------------------------------------------------------------
    local systemMessage = display.newGroup()
    local sysBox
    local sysCan
    local sysM1
    
    local function canTap( event )
        sysBox.alpha = 0
        sysCan.alpha = 0
        sysM1.alpha = 0
        round = 1
        roundCheck()
        audio.play(clickSound)
    end


    sysBox = display.newImageRect("image/UI/시스템창.png", 1100,700)
    sysBox.x, sysBox.y = display.contentWidth*0.5, display.contentHeight*0.5
    systemMessage:insert(sysBox)

 sysCan = display.newImageRect("image/UI/선택UI_끄기버튼.png", 80,80)
    sysCan.x, sysCan.y = display.contentWidth*0.73, display.contentHeight*0.26
    systemMessage:insert(sysCan)
    sysCan:addEventListener("tap",canTap)

 sysM1 = "MISSION : 약 제조 실습\n\n창의적이고 능동적으로 업무를 수행하는 전문 약학인!\n솜솜이의 말을 듣고 그에 맞는 약을 제조해주자.\n창을 닫는 순간부터 시작!\n\n( 총 3문제 / 도전기회 3회 )"
 sysM1 = display.newText(sysM1,display.contentWidth*0.5, display.contentHeight*0.52,font)
    systemMessage:insert(sysM1)

sysM1.size = 60
sysM1:setFillColor(0.973,0.318,0.671)
-----------------------------------------------------------------------------------------
    
----- ↓ heart(display & check) / life (value) -------------------------------------------
  
    local life = 3
  
    local heartGroup = display.newGroup()
    local heartSet = display.newImageRect("image/UI/체력하트_회색.png",300,100)
        heartSet.x, heartSet.y = display.contentWidth*0.92, display.contentHeight*0.05
    heartGroup:insert(heartSet)

    local heart1 = display.newImageRect("image/UI/체력하트_색깔.png",120,100)
        heart1.x, heart1.y = display.contentWidth*0.872, display.contentHeight*0.05
            heartGroup:insert(heart1)
        
    local heart2 = display.newImageRect("image/UI/체력하트_색깔.png",120,100)
        heart2.x, heart2.y = display.contentWidth*0.92, display.contentHeight*0.05
            heartGroup:insert(heart2)
        
    local heart3 = display.newImageRect("image/UI/체력하트_색깔.png",120,100)
        heart3.x, heart3.y = display.contentWidth*0.967, display.contentHeight*0.05
            heartGroup:insert(heart3)
            
    local function lifeCheck()
        if (life == 2) then
            heart3.alpha = 0
        elseif ( life == 1) then
            heart3.alpha = 0
            heart2.alpha = 0
        elseif (life == 0) then
            heart1.alpha = 0
            
            -- fail
            composer.gotoScene("medecine_endingFail")
            -- 체력차감
            local StatusData = jsonParse("json/status.json")
            StatusData.stamina = StatusData.stamina - 1
            jsonSave("json/status.json", StatusData)
            
        end
    end
-----------------------------------------------------------------------------------------

    
----- ↓ select medicine -----------------------------------------------------------------

    local selectMedi = {}
    local index = 1
    local length = 0
    
     local function dragMedi( event )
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
                 if ( event.target.x > made.x - 240 and event.target.x < made.x + 240
                     and event.target.y > made.y - 125 and event.target.y < made.y + 125) then
                     print(event.target.id)
                     
                     selectMedi[index] = event.target.id
                     index = index+1
                     length = length+1
                 else
                     event.target.x = event.target.initX
                     event.target.y = event.target.initY
                 end
             else
                 display.getCurrentStage():setFocus( nil )
                 event.target.isFocus = false
             end
         end
     end

-----------------------------------------------------------------------------------------
    
------ ↓ medicine display ---------------------------------------------------------------
    local mediGroup = display.newGroup()
    
    local cough = display.newImageRect("image/UI/약학 게임 UI/약_기침약.png",300,200)
        cough.x, cough.y = display.contentWidth*0.21, display.contentHeight*0.28
        cough:addEventListener("touch", dragMedi)
        cough.id = 1
        
    local painkiller = display.newImageRect("image/UI/약학 게임 UI/약_진통제.png",200,160)
        painkiller.x, painkiller.y = display.contentWidth*0.4, display.contentHeight*0.29
    painkiller:addEventListener("touch", dragMedi)
    painkiller.id = 2
    
    local vitaminC = display.newImageRect("image/UI/약학 게임 UI/약_비타민c.png",300,160)
        vitaminC.x, vitaminC.y = display.contentWidth*0.6, display.contentHeight*0.29
    vitaminC:addEventListener("touch", dragMedi)
    vitaminC.id = 3
    
    local protein = display.newImageRect("image/UI/약학 게임 UI/약_프로틴.png",250,150)
        protein.x, protein.y = display.contentWidth*0.8, display.contentHeight*0.29
    protein:addEventListener("touch", dragMedi)
    protein.id = 4
    
    local snot = display.newImageRect("image/UI/약학 게임 UI/약_콧물약.png",300,150)
        snot.x, snot.y = display.contentWidth*0.21, display.contentHeight*0.55
    snot:addEventListener("touch", dragMedi)
    snot.id = 5
        
    local iron = display.newImageRect("image/UI/약학 게임 UI/약_철분제.png",250,150)
        iron.x, iron.y = display.contentWidth*0.4, display.contentHeight*0.55
    iron:addEventListener("touch", dragMedi)
    iron.id = 6
    
    local vitaminD = display.newImageRect("image/UI/약학 게임 UI/약_비타민d.png",300,160)
        vitaminD.x, vitaminD.y = display.contentWidth*0.6, display.contentHeight*0.55
    vitaminD:addEventListener("touch", dragMedi)
    vitaminD.id = 7
    
    local caffeine = display.newImageRect("image/UI/약학 게임 UI/약_카페인농축액.png",250,200)
        caffeine.x, caffeine.y = display.contentWidth*0.8, display.contentHeight*0.55
    caffeine:addEventListener("touch", dragMedi)
    caffeine.id = 8
    
 -----------------------------------------------------------------------------------------
 
 ----- ↓ medicine Redisplay --------------------------------------------------------------
    local function reDisplay()
        cough.x, cough.y = display.contentWidth*0.21, display.contentHeight*0.28
        painkiller.x, painkiller.y = display.contentWidth*0.4, display.contentHeight*0.29
        vitaminC.x, vitaminC.y = display.contentWidth*0.6, display.contentHeight*0.29
        protein.x, protein.y = display.contentWidth*0.8, display.contentHeight*0.29
        snot.x, snot.y = display.contentWidth*0.21, display.contentHeight*0.55
        iron.x, iron.y = display.contentWidth*0.4, display.contentHeight*0.55
        vitaminD.x, vitaminD.y = display.contentWidth*0.6, display.contentHeight*0.55
        caffeine.x, caffeine.y = display.contentWidth*0.8, display.contentHeight*0.55
    end
    
-----------------------------------------------------------------------------------------
 
----- ↓ answer check --------------------------------------------------------------------
    
    local answer1 = {1, 5}
    local answer2 = {2, 6}
    local answer3 = {3, 7}
    
    -- sorting
    local function sorting (sel)
        local temp = 0
        for i=1, #sel do
            for j=1, #sel-i do
                if (sel[j] > sel[j+1]) then
                    temp = sel[j]
                    sel[j] = sel[j+1]
                    sel[j+1] = temp
                end
            end
        end
    end
    
    -- compare answer
    local function answerChe(ar)
        local correct = 0
        
        while(#selectMedi > length) do
            table.remove(selectMedi, length+1)
        end
        
        sorting(selectMedi)
        for i=1, #selectMedi do
            if (selectMedi[i] == ar[i]) then
                correct = correct+1
            else
                correct = correct-1
            end
        end
        return correct
    end
    
    local function checkA ( event )
    
        if (round == 1 ) then
            reDisplay()
           if(answerChe(answer1)>=2) then
                somsom.fill = image1
                somsom.isShowing = "image1"
                audio.play(successSound)
                round = 2
                roundCheck()
                index = 1
                length = 0
            else
                somsom.fill = image2
                somsom.isShowing = "image2"
                audio.play(failSound)
                life = life-1
                lifeCheck()
                index = 1
                length = 0
            end
            
        elseif (round == 2) then
            reDisplay()
            if(answerChe(answer2)>=2) then
                somsom.fill = image1
                somsom.isShowing = "image1"
                audio.play(successSound)
                round = 3
                roundCheck()
                index = 1
                length = 0
            else
                somsom.fill = image2
                somsom.isShowing = "image2"
                audio.play(failSound)
                life = life-1
                lifeCheck()
                index = 1
                length = 0
            end
            
        elseif (round == 3) then
             reDisplay()
            if(answerChe(answer3)>=2) then
                print("1 clear")
                somsom.fill = image1
                somsom.isShowing = "image1"
                index = 1
                length = 0
                
                -- success
                composer.gotoScene("medecine_ending")
                
            else
                somsom.fill = image2
                somsom.isShowing = "image2"
                audio.play(failSound)
                index = 1
                length = 0
                life = life-1
                lifeCheck()
            end
    
        end
    end
    
    select:addEventListener("tap", checkA)
-----------------------------------------------------------------------------------------

----- ↓ select reset --------------------------------------------------------------------

    local function resetMedi( event )
        reDisplay()
        index = 1
        length = 0
    end
    
    resetB:addEventListener("tap",resetMedi)
-----------------------------------------------------------------------------------------
    
    local backSound = audio.loadSound("BGM/약학관_게임.mp3")
    audio.play(backSound, {loops = -1})
    
----- ↓ layer group ----------------------------------------------------------------------
    sceneGroup:insert(background)
    sceneGroup:insert(requestGroup)
    sceneGroup:insert(menu)
    
    sceneGroup:insert(heartSet)
    sceneGroup:insert(heart1)
    sceneGroup:insert(heart2)
    sceneGroup:insert(heart3)
    
    sceneGroup:insert(somsom)
    sceneGroup:insert(resetB)
    sceneGroup:insert(made)
    sceneGroup:insert(select)

    sceneGroup:insert(cough)
    sceneGroup:insert(snot)
    sceneGroup:insert(protein)
    sceneGroup:insert(iron)
    sceneGroup:insert(painkiller)
    sceneGroup:insert(vitaminC)
    sceneGroup:insert(vitaminD)
    sceneGroup:insert(caffeine)
    
    sceneGroup:insert(systemMessage)
-----------------------------------------------------------------------------------------
    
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
        
        audio.pause(backSound)
        composer.removeScene('medecine_game')
  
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
