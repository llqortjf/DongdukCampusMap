-----------------------------------------------------------------------------------------
--
-- card_game.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
    
-------- time value ---------------
    local timeAttack
    local delay
-----------------------------------
    
function scene:create( event )
	local sceneGroup = self.view

----- ↓ timeAttack ----------------------------------------------------------------------
    local time = 60
    
    local timeA = display.newText(time, display.contentWidth*0.94, display.contentHeight*0.07,font)
    timeA.size = 100
    timeA:setFillColor(1)
    
    local function counter( event )
        
        time = time-1
        timeA.text = time
        
        if (time == 5) then
            timeA:setFillColor(0.996,0.184,0.506)
        end
        if (time == 0) then
            timeA.alpha = 0
            audio.pause(backSound)
            -- fail
            composer.gotoScene("card_endingFail")
            
        end
    
    end
    
    timeAttack = timer.performWithDelay(1000,counter,60)
    timer.pause(timeAttack)
    
    local dTime = display.newText(5, display.contentWidth*0.1, display.contentHeight*0.46,font)
    dTime.size = 120
    dTime:setFillColor(0.973,0.318,0.671)

-----------------------------------------------------------------------------------------

----- ↓ background ----------------------------------------------------------------------

    local background = display.newImageRect("image/UI/응화 게임 UI/응화게임_UI.png", display.contentWidth, display.contentHeight)
     background.x, background.y = display.contentWidth/2, display.contentHeight/2
     
-----------------------------------------------------------------------------------------

----- ↓ system message ------------------------------------------------------------------

    local systemMessage = display.newGroup();
    local box
    local cancelB
    local sysM1
    local sysM2
    local sysM3
    
    local function canTap( event )
        box.alpha = 0
        cancelB.alpha = 0
        sysM1.alpha = 0
        sysM2.alpha = 0
        sysM3.alpha = 0
        timer.resume(delay)
        audio.play(clickSound)
    end
    
    box = display.newImageRect("image/UI/시스템창.png", 1200,700)
        box.x, box.y = display.contentWidth*0.6, display.contentHeight*0.5
        systemMessage:insert(box)
    
     cancelB = display.newImageRect("image/UI/선택UI_끄기버튼.png", 80,80)
        cancelB.x, cancelB.y = display.contentWidth*0.86, display.contentHeight*0.255
        systemMessage:insert(cancelB)
     cancelB:addEventListener("tap",canTap)
    
    
     sysM1 ="MISSION: 원소 기호 암기"
        sysM1 = display.newText(sysM1,display.contentWidth*0.5, display.contentHeight*0.34,font)
        systemMessage:insert(sysM1)
        
    sysM2 = "화학 지식의 기본은 주기율표!\n화면에 나타나는 원소 기호와 주기율 순서를 암기한 후 \n올바르게 매치해보자.\n창을 닫는 순간부터 시작!\n"
        sysM2 = display.newText(sysM2,display.contentWidth*0.6, display.contentHeight*0.55,font)
        systemMessage:insert(sysM2)
    
    sysM3 = " ( 제한시간 60초 / 도전기회 3회 ) "
        sysM3 = display.newText(sysM3,display.contentWidth*0.5, display.contentHeight*0.7,font)
        systemMessage:insert(sysM3)
    
    sysM1.size = 60
    sysM1:setFillColor(0.973,0.318,0.671)

    sysM2.size = 60
    sysM2:setFillColor(0.973,0.318,0.671)
    
    sysM3.size = 60
    sysM3:setFillColor(0.973,0.318,0.671)

-----------------------------------------------------------------------------------------
    
----- ↓ round ---------------------------------------------------------------------------

    local round = display.newText(1, display.contentWidth*0.65, display.contentHeight*0.07,font)
    round.size = 100
    round:setFillColor(0.996,0.184,0.506)
    
    if (round.text == '2' or round.text == '3' ) then
        dTime.text = '5'
        startDelay()
    end
    
-----------------------------------------------------------------------------------------

----- ↓ score ---------------------------------------------------------------------------

    local score = display.newText(0, display.contentWidth*0.35, display.contentHeight*0.07,font)
    score.size = 100
    score:setFillColor(0.969,0.314,0.663)
    
-----------------------------------------------------------------------------------------

----- ↓ elements list -------------------------------------------------------------------

    local cardGroup = display.newGroup();
    local card = {}
        
    local cardData = {
        "1", "2", "3", "4", "5", "6", "7", "8", "9", "10",
        "11", "12", "13", "14", "15", "16", "17", "18", "19", "20",
    
        "H", "He", "Li", "Be", "B", "C", "N", "O", "F", "Ne",
        "Na", "Mg", "Al", "Si", "P", "S", "Cl", "Ar", "K", "Ca"
        }
        
    local pair = display.newImageRect("image/UI/응화 게임 UI/응화게임_연결선.png",1320,200)
     pair.x, pair.y = display.contentWidth*0.6, display.contentHeight*0.51
     pair.alpha = 0
     
-----------------------------------------------------------------------------------------

----- ↓ card random ---------------------------------------------------------------------

    local ran = {}
    local n

    local function same(N,R)
        for i=1, 5 do
            if(R[i] == N) then
                return false
            end
        end
        return true
    end
    
    local function cardRandom()
        for i=1, 5 do
            repeat
                n = math.random(20)
            until (same(n,ran))
            ran[i] = n
        end
    end
    
-----------------------------------------------------------------------------------------

----- ↓ card shuffle --------------------------------------------------------------------

    local shu = {}
    
    local function shuffle(t)
        if (type(t)~="table") then
            return false
        end
        for i = #t, 1, -1 do
            local j = math.random(i)
            t[i], t[j] = t[j], t[i]
            shu[i] = t[i]
        end
        return t
    end
    
-----------------------------------------------------------------------------------------

----- ↓ card display1  ------------------------------------------------------------------

local function cardDisplay()
    cardRandom()
    pair.alpha = 1
    for i=1, 5 do
        card[i] = display.newImageRect(cardGroup, "image/UI/응화 게임 UI/기본카드/응화카드_"..(ran[i])..".png",200,300)
        card[i].x, card[i].y = display.contentWidth*0.16+280*i, display.contentHeight*0.35
        card[i].name = i
           
        card[i+5] = display.newImageRect(cardGroup, "image/UI/응화 게임 UI/기본카드/응화카드_"..(ran[i]+20)..".png",200,300)
        card[i+5].x, card[i+5].y = display.contentWidth*0.16+280*(i), display.contentHeight*0.67
        card[i+5].name = i
    end
end

cardDisplay()

-----------------------------------------------------------------------------------------
    
----- ↓ card tap event ------------------------------------------------------------------

    local count = 0
    local sel1
    local sel2
    
    local function selectCard ( event )
        if(count == 0) then
            sel1 = event.target.name
            sel2 = event.target
            event.target:rotate(10)
            count = count+1
        else
            if(sel2 == event.target) then
               sel2:rotate(0)
               count = 0
            end
            if (sel1 == event.target.name and sel2~=event.target) then
                event.target:rotate(10)
                sel2:setFillColor(1,1,1,0.5)
                sel2.alpha = 0.2
                event.target.isShowing = "correct"
                event.target:setFillColor(1,1,1,0.5)
                event.target.alpha = 0.2
                score.text = score.text+1
                count = 0
            else
                sel2:rotate(-10)
                count = 0
            end
            
       ----- ↓ round & score check ----------------------
            if (round.text == '1' and score.text == '5') then
                    for i=1, 5 do
                        display.remove(card[i])
                        display.remove(card[i+5])
                        card[i]=nil
                        card[i+5]=nill
                    end
                audio.play(successSound)
                cardDisplay()
                round.text = round.text+1
                score.text = '0'
                dTime.text = '5'
                dTime.alpha = 1
            elseif (round.text == '2' and score.text == '5') then
                    for i=1, 5 do
                        display.remove(card[i])
                        display.remove(card[i+5])
                        card[i]=nil
                        card[i+5]=nill
                    end
                audio.play(successSound)
                cardDisplay()
                round.text = round.text+1
                score.text = '0'
                dTime.text = '5'
                dTime.alpha = 1
            elseif (round.text == '3'and score.text=='5') then
                    score.text = '0'
                    timeA.alpha = 0
                    audio.pause(backSound)
                    -- success
                    composer.gotoScene("card_ending")
            end
        end
    end
    
-----------------------------------------------------------------------------------------

----- ↓ shuffeld card display -----------------------------------------------------------

    local function cardShuffle()
        pair.alpha=0
        shuffle(cardData)
        local shu = {}
            for i=1, 5 do
                shu[i] = shuffle(card)[i]
            end
        
        for i=1, 5 do
            card[i].x, card[i].y = display.contentWidth*0.16+280*i, display.contentHeight*0.35
            card[i]:addEventListener("tap",selectCard)
                
            card[i+5].x, card[i+5].y = display.contentWidth*0.16+280*(i), display.contentHeight*0.67
            card[i+5]:addEventListener("tap",selectCard)
        end
    end
    
-----------------------------------------------------------------------------------------

----- ↓ timeDelay shuffle ---------------------------------------------------------------
    
    local function startDelay ( event )
    
        dTime.text = dTime.text-1
        if (dTime.text == '0') then
            timer.resume(timeAttack)
            cardShuffle()
            dTime.alpha = 0
        elseif (dTime.text == '1' or dTime.text == '2' or dTime.text == '3' or dTime.text == '4' or dTime.text=='5') then
            timer.pause(timeAttack)
        end
    end
    
    delay = timer.performWithDelay(1000, startDelay, -1)
    dTime:addEventListener("timer",startDelay)
    timer.pause(delay)
    
    sceneGroup:insert(dTime)
    
-----------------------------------------------------------------------------------------

----- ↓ menu ----------------------------------------------------------------------------

    local menu = display.newImageRect("image/UI/일시정지 버튼.png",100,100)
    menu.x, menu.y = display.contentWidth*0.03, display.contentHeight*0.06

    local function tapMenu( event )
        timer.pause(timeAttack)
        timer.pause(delay)
        composer.setVariable("timeAttack", timeAttack)
        composer.setVariable("delay",delay)
        composer.showOverlay('card_menu')
        audio.pause(backSound)
        audio.play(clickSound)
    end
    menu:addEventListener("tap",tapMenu)

-----------------------------------------------------------------------------------------

local backSound = audio.loadSound("BGM/예지관_게임.mp3")
audio.play(backSound, {loops = -1})

----- ↓ layer group ---------------------------------------------------------------------
    sceneGroup:insert(background)
    sceneGroup:insert(pair)
    sceneGroup:insert(cardGroup)
    sceneGroup:insert(round)
    sceneGroup:insert(score)
    sceneGroup:insert(timeA)
    sceneGroup:insert(menu)
    sceneGroup:insert(dTime)
    
    sceneGroup:insert(systemMessage)
    sceneGroup:insert(box)
    sceneGroup:insert(cancelB)
    sceneGroup:insert(sysM1)
    sceneGroup:insert(sysM2)
    sceneGroup:insert(sysM3)
    
-----------------------------------------------------------------------------------------

end


---------------------------------------------------------------------------------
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
        -- INSERT code here to pause the scene
        -- e.g. stop timers, stop animation, unload sounds, etc.)
        
----- ↓ audio stop -----------------------------------------------------
        audio.pause(backSound)
------------------------------------------------------------------------
----- ↓ removeScene ----------------------------------------------------
        composer.removeScene('card_game')
-------------------------------------------------------------------------
----- ↓ timer remove ----------------------------------------------------
        --timer.cancel( timeAttack )
        --timer.cancel( delay )
-------------------------------------------------------------------------

	elseif phase == "did" then
		-- Called when the scene is now off screen
	end
end

function scene:destroy( event )
	local sceneGroup = self.view
	timer.cancel( timeAttack )
        timer.cancel( delay )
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

