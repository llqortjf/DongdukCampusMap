local composer = require( "composer" )
local scene = composer.newScene()

local function vendingMachineManager ( event )
        local vendingMachineGroup = display.newGroup()
        local purchaseCheckGroup = display.newGroup()

        local vendingMachine = display.newImage("image/UI/매점UI/매점_자판기.png")
        vendingMachine.x, vendingMachine.y = display.contentWidth / 2, display.contentHeight / 2

        vendingMachineProductNum = 0
        local product = {}
        local productButton = {}
        product[1] = display.newImage("image/UI/인벤토리_아이템/아이콘_마이쮸.png")
	    product[2] = display.newImage("image/UI/인벤토리_아이템/아이콘_커피.png")
	    product[3] = display.newImage("image/UI/인벤토리_아이템/아이콘_자일리톨.png")
	    product[4] = display.newImage("image/UI/인벤토리_아이템/아이콘_아이스티.png")

        for i = 1, 4 do
            
            if (i < 3) then
                product[i].x, product[i].y = display.contentWidth * 0.23 + 350*i, display.contentHeight*0.19
            else
                product[i].x, product[i].y = display.contentWidth * 0.23 + 350*(i - 2), display.contentHeight*0.5
            end
            productButton[i] = display.newImage("image/UI/메인UI/메인UI_하트색깔.png")
            productButton[i].x, productButton[i].y = product[i].x, product[i].y + 150
        end

        local vendingMachineExitButton = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png")
        vendingMachineExitButton.x, vendingMachineExitButton.y = display.contentWidth * 0.785, display.contentHeight * 0.23

        local purcahsePanel = display.newImage("image/UI/매점UI/매점_자판기구매버튼.png")
        purcahsePanel.x, purcahsePanel.y = display.contentWidth / 2, display.contentHeight / 2
        purcahsePanel.alpha = 0
        local purchaseYesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
        purchaseYesButton.x, purchaseYesButton.y = display.contentWidth * 0.4, display.contentHeight * 0.53
        local purchaseNoButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
        purchaseNoButton.x, purchaseNoButton.y = display.contentWidth * 0.6, display.contentHeight * 0.53
        
        local purchaseText = display.newText("구매하시겠습니까?", display.contentWidth / 2, display.contentHeight * 0.4, font)
        purchaseText.size = 80
        purchaseText:setFillColor(0)

        vendingMachineGroup:insert(vendingMachine)
        for i = 1, 4 do
            vendingMachineGroup:insert(product[i])
            vendingMachineGroup:insert(productButton[i])
        end
        vendingMachineGroup:insert(vendingMachineExitButton)
        
        purchaseCheckGroup:insert(purcahsePanel)
        purchaseCheckGroup:insert(purchaseYesButton)
        purchaseCheckGroup:insert(purchaseNoButton)
        purchaseCheckGroup:insert(purchaseText)
        purchaseCheckGroup.alpha = 0
    

    ---------
    ------------------------------------------
    local function purchaseGroupActive1 ( event )
        purchaseCheckGroup.alpha = 1
        vendingMachineProductNum = 1
    end

    local function purchaseGroupActive2 ( event )
        purchaseCheckGroup.alpha = 1
        vendingMachineProductNum = 2
    end

    local function purchaseGroupActive3 ( event )
        purchaseCheckGroup.alpha = 1
        vendingMachineProductNum = 3
    end

    local function purchaseGroupActive4 ( event )
        purchaseCheckGroup.alpha = 1
        vendingMachineProductNum = 4
    end

    
    local function purchaseYes ( index )
        print(vendingMachineProductNum.."구매")
        local ItemData = jsonParse("json/staminaItemAmount.json")
        if (vendingMachineProductNum == 1) then
            ItemData.jelly = ItemData.jelly + 1
        elseif (vendingMachineProductNum == 2) then
            ItemData.coffee = ItemData.coffee + 1
        elseif (vendingMachineProductNum == 3) then
            ItemData.xylitol = ItemData.xylitol + 1
        elseif (vendingMachineProductNum == 4) then
            ItemData.iceTea = ItemData.iceTea + 1
        end
        jsonSave("json/staminaItemAmount.json", ItemData)
        -- 아이템 증가 json
        purchaseCheckGroup.alpha = 0
    end
    purchaseYesButton:addEventListener("tap", purchaseYes)

    function purchaseNoButton:tap ( event)
        purchaseCheckGroup.alpha = 0
    end
    purchaseNoButton:addEventListener("tap", purchaseNoButton)
    -- 자판기 -----------------------------------------------------------------------
	local function productPurchase1 ( event )
        purchaseGroupActive1()
    end

    local function productPurchase2 ( event )
        purchaseGroupActive2()
    end

    local function productPurchase3 ( event )
        purchaseGroupActive3()
    end

    local function productPurchase4 ( event )
        purchaseGroupActive4()
    end

    productButton[1]:addEventListener("tap", productPurchase1)
    productButton[2]:addEventListener("tap", productPurchase2)
    productButton[3]:addEventListener("tap", productPurchase3)
    productButton[4]:addEventListener("tap", productPurchase4)
	
    function vendingMachineExitButton:tap ( event )
        vendingMachineGroup.alpha = 0
        building8Index = 20
    end
    vendingMachineExitButton:addEventListener("tap", vendingMachineExitButton)
    
    


end

return vendingMachineManager