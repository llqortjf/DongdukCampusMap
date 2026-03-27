local composer = require( "composer" )
local scene = composer.newScene()
local vendingMachineManager = require("vendingMachine")

local function vendingMachineYesOrNo ( )
    local yesOrNoGroup = display.newGroup()
    local yesButton = display.newImage("image/UI/선택UI/선택UI_예.png")
    yesButton.x, yesButton.y = display.contentWidth * 0.65, display.contentHeight * 0.87
    local noButton = display.newImage("image/UI/선택UI/선택UI_아니오.png")
    noButton.x, noButton.y = display.contentWidth * 0.85, display.contentHeight * 0.87
    
    yesOrNoGroup:insert(yesButton)
    yesOrNoGroup:insert(noButton)

    yesOrNoGroup.alpha = 1

    function yesButton:tap ( event )
        -- 자판기 함수 호출
        vendingMachineManager()
    end
    yesButton:addEventListener("tap", yesButton)



    function noButton:tap ( event )
        yesOrNoGroup.alpha = 0
        display.remove( yesOrNoGroup )
        yesButton.alpha = 0
        noButton.alpha = 0
        yesOrNoGroup.alpha = 0
        if (building8Index == 20) then
            display.remove(noButton)
            display.remove(yesButton)
            noButton.alpha = 0
            yesButton.alpha = 0
            composer.gotoScene("firstMap")
        end
    end
    noButton:addEventListener("tap", noButton)

    return yesOrNoGroup

end


return vendingMachineYesOrNo