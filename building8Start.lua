-----------------------------------------------------------------------------------------
--
-- building8.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()
local nextScript = require("scriptManager")
local vendingMachineManager = require("vendingMachine")
local vendingMachineYesOrNo = require("vendingMachineYesOrNo")

function scene:create( event )
    --[[
        scrip) 자판기를 이용하시겠습니까?

예 > 메뉴 팝업창 > 원하는 아이템 클릭 > 000을 구매하시겠습니까? >
구매 완료되었습니다. / 잔액이 부족합니다.
    ]]
    -- 그룹화
	local sceneGroup = self.view
	local yesOrNoGroup = display.newGroup() -- 예 아니오
    local vendingMachineGroup = display.newGroup() -- 자판기
    local purchaseCheckGroup = display.newGroup() -- 상품 구매 확인
    -- 자판기 이미지와, 상품이미지(배열 혹은 2차원배열), 버튼?
    -- 자판기에서 획득하면 json파일 변할 가능성.

	-- Called when the scene's view does not exist.
	-- ↓ MAP 구현 (background, building1 ~ building14, arrow{9}, emptyPiece, piece{7}) -------
    ------------------------------------------------------------------------------------------
    local background = display.newImage("image/배경/솜솜배경/배경_대학원건물.png", display.contentCenterX, display.contentCenterY)

    local building8YesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    building8YesButton.x, building8YesButton.y = display.contentWidth * 0.65, display.contentHeight * 0.87
    local building8NoButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    building8NoButton.x, building8NoButton.y = display.contentWidth * 0.85, display.contentHeight * 0.67
    building8NoButton.alpha = 0

    local vendingMachine = display.newImage("image/UI/시스템창.png")
    vendingMachine.x, vendingMachine.y = display.contentWidth / 2, display.contentHeight / 2

    local product = {}
    local productButton = {}
    for i = 1, 5 do
        product[i] = display.newImage("image/UI/메인UI/메인UI_가방.png")
        product[i].x, product[i].y = display.contentWidth * 0.1 + 250*i, display.contentHeight*0.5
        productButton[i] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png")
        productButton[i].x, productButton[i].y = product[i].x, product[i].y + 130
    end
    local vendingMachineExitButton = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png")
    vendingMachineExitButton.x, vendingMachineExitButton.y = display.contentWidth / 2, display.contentHeight * 0.7

    local purcahsePanel = display.newImage("image/UI/선택UI/선택UI_박스.png")
    purcahsePanel.x, purcahsePanel.y = display.contentWidth / 2, display.contentHeight / 2

    local purchaseYesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    purchaseYesButton.x, purchaseYesButton.y = display.contentWidth * 0.4, display.contentHeight * 0.53
    local purchaseNoButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    purchaseNoButton.x, purchaseNoButton.y = display.contentWidth * 0.6, display.contentHeight * 0.53
    local purchaseText = display.newText("구매하시겠습니까?", display.contentWidth / 2, display.contentHeight * 0.4, font)
    purchaseText.size = 80
    purchaseText:setFillColor(0)
    ------------------------------------------------------------------------------------------
    -- ↑ 지도 및 이동 변수 구현 (background, building, arrow, emptyPiece, piece, moveYes, moveNo)


    -- ↓ 건물 터치 & 이동 함수 구현 () ---------------------------------------------------------
    ------------------------------------------------------------------------------------------
    
    ------------------------------------------------------------------------------------------


    -- ↓ 씬 정리 ------------------------------------------------------------------------------
    ------------------------------------------------------------------------------------------
    -- all objects must be added to group (e.g. self.view)
	sceneGroup:insert( background )
   

    vendingMachineGroup:insert(vendingMachine)
    for i = 1, 5 do
        vendingMachineGroup:insert(product[i])
        vendingMachineGroup:insert(productButton[i])
    end
    vendingMachineGroup:insert(vendingMachineExitButton)
    


    purchaseCheckGroup:insert(purcahsePanel)
    purchaseCheckGroup:insert(purchaseYesButton)
    purchaseCheckGroup:insert(purchaseNoButton)
    purchaseCheckGroup:insert(purchaseText)

    sceneGroup:insert(building8YesButton)
    sceneGroup:insert(building8NoButton)
    vendingMachineYesOrNo()
            vendingMachineYesOrNoGroup = display.newGroup()
            sceneGroup:insert(vendingMachineYesOrNoGroup)



    vendingMachineGroup.alpha = 0
    yesOrNoGroup.alpha = 0
    purchaseCheckGroup.alpha = 0
    ------------------------------------------------------------------------------------------
    -- ↑ 씬 정리 ------------------------------------------------------------------------------
    building8Index = 0

    -- 함수 -----------------------------------------------------------------------
    ---------------------------------------------------------------------------

	-- 예 아니오 함수 -----------------------------------------------------------------------
    --------------------------------------------------------------------------------------------------------------
    

    -- 클릭 관련 이벤트, 대화 함수 호출 --------------------------------------------------------------------------
    print("대학원")
    nextScript("building8Start", 1)
    function background:tap(event)
        building8IsScriptEnd = composer.getVariable("isScriptEnd")
        if(building8IsScriptEnd == true and building8Index == 0) then
            print("..끝!!!")
                        building8Index = 20
            vendingMachineYesOrNoGroup.alpha = 0
        end

        print(building8Index) 
    end
    background:addEventListener("tap", background)

end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
    building8IsScriptEnd = false
	building8Index = 0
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
	building8Index = 0

    composer.removeScene("building8Start")
	if event.phase == "will" then
		-- Called when the scene is on screen and is about to move off screen
		--
        building8Index = 0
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
