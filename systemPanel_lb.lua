-----------------------------------------------------------------------------------------
--
-- systemPanel.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local scene = composer.newScene()

--[[중요!! 
    local systemPanel = require("systemPanel") 필요. 상단 scene함수 밖에 작성
]]
--[[
    3초후에 자동닫힘.
    닫기 클릭시 바로 닫힘.
]]

local function systemPanel ( systemMessage )
	-- 각 씬에서 적절한 문자열 넘겨주기.

    -- 오브젝트 들
    -- 그룹화
    systemGroup = display.newGroup()

    -- 시스템 창
    systemPanel = display.newImage("image/UI/시스템창.png")
    systemPanel.x, systemPanel.y = display.contentWidth / 2, display.contentHeight / 2
    -- 나가기 버튼
    exitButton = display.newImage("image/UI/선택UI/선택UI_끄기버튼.png")
    exitButton.x, exitButton.y = display.contentWidth * 0.785, display.contentHeight * 0.23
    -- 시스템 창 제목 부분 "시스템 메시지"
    systemTitle = display.newText("시스템 메시지", systemPanel.x, systemPanel.y - 285, font)
    systemTitle.size = 80
    systemTitle:setFillColor(1)
    -- 글자 설정. lua 개발자 문서 참고하였습니다.
    local options = 
    {
        text = systemMessage, -- 매개변수를 텍스트에
        x = systemPanel.x+100,
        y = systemPanel.y + 70,
        width = systemPanel.contentWidth * 0.8,
        height = systemPanel.contentHeight * 0.7,
        font = font,   
        align = "left"  -- Alignment parameter
    }
    content = display.newText(options)
    content.size = 55
    content:setFillColor(1, 0.185, 0.5)

    -- 씬 정리 ---------------------------------------------------------------------------
    systemGroup:insert(systemPanel)
    systemGroup:insert(exitButton)
    systemGroup:insert(content)
    systemGroup:insert(systemTitle)

    -- 시스템 창 닫는 함수 -------------------------------------------------------------------------
    function removeSystemPanel( event )
        display.remove( systemGroup )
        audio.play(library_mouseClick)
        if(composer.getSceneName( "current" ) ~= "library1") then
            print(0)
            composer.gotoScene("library1")
        end
    end
    exitButton:addEventListener("tap", removeSystemPanel)
end

return systemPanel