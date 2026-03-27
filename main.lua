-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------

-- show default status bar (iOS)
display.setStatusBar( display.DefaultStatusBar )

-- include Corona's "widget" library
local widget = require "widget"
local composer = require "composer"
--local loadsave = require( "loadsave" )

backgroundMusic = audio.loadStream( "BGM/피아노뚱땅.mp3" )
somSuccessSound = audio.loadSound( "BGM/성공.mp3" )
somFailSound = audio.loadSound( "BGM/실패.mp3" )
mouseClick = audio.loadSound( "BGM/마우스클릭.mp3" )
put = audio.loadSound("BGM/뾱.wav")
walkSound = audio.loadSound( "BGM/발자국소리.mp3" )

showTipNumber_main = {}

for i = 1, 12 do
	showTipNumber_main[i] = false
end

-- json -------------------------------

local json = require "json"

-- json parsing
function jsonParse( src ) --json파싱 함수
	local filename = system.pathForFile( src )

	local data, pos, msg = json.decodeFile( filename )

	if (data) then
		return data
	else
		print("WARNING: " .. pos, msg)
		return nil
	end
end

-- json save
function jsonSave( src, data )
	local filename = system.pathForFile( src )

	local text, pos, msg = json.encode( data )

	local file, errorString = io.open( filename, "w" )

	print(filename)
	if not file then
		print( "File error: " .. errorString )
	else
		file:write(text)
		io.close( file )
	end
end


local StatusData = jsonParse("json/status.json")

-- 전역변수 ---------------------------------------------------
--[[
-- 입장 가능
-- 미니 게임 O
백주년 - building1
숭인관 - building2
약학관 - building3
예지관 - building4
음악관 - building5
인문관 - building6
춘강 - building7
-- 미니 게임 X
대학원 - building8
본관 - building9
-- 입장 불가능
목화관 - building11
운동장 - building12
인덕관 - building13
학생관 - building14
]]

buildingText = {}
buildingText[1] = "백주년"
buildingText[2] = "숭인관"
buildingText[3] = "약학관"
buildingText[4] = "예지관"
buildingText[5] = "음악관"
buildingText[6] = "인문관"
buildingText[7] = "춘강학술정보관"
buildingText[8] = "대학원"
buildingText[9] = "본관"

--어느 지역뚫렸는지 배열로
--[[
	buildingClearArray = {
		false, false, false, false, false, false, false
	}
	bossClear = false
	tipGainArray = {
		false, false, false
	}
	stamina = 0
	staminaPotion = 0
	totalLeftTime = 3600
	userName = ""

loadsave.saveTable( status, "tmp.json" )
]]

buildingClearArray = StatusData.buildingClearArray
bossClear = StatusData.bossClear -- boolean으로
tipGainArray = StatusData.tipGainArray-- 배열
tutorialClear = StatusData.tutorialClear
stamina = StatusData.stamina -- 체력 숫자형.
staminaPotion = StatusData.staminaPotion -- 체력 포션 얼마나 있는지 숫자형?
totalLeftTime = StatusData.totalLeftTime -- 타임어택 숫자형 변수. 시간이 얼마나 남았는지 저장
userName = StatusData.userName

-- soundTable 임시.. 추후 수정
soundTable = {


}

musicGame_bgMusic1 = audio.loadStream("BGM/음악관_게임_피아노.mp3")
musicGame_bgMusic2 = audio.loadStream("BGM/음악관_게임_관악기.mp3")
musicGame_bgMusic3 = audio.loadStream("BGM/음악관_게임_성악.mp3")
musicGame_mouseClick = audio.loadSound("BGM/마우스클릭.mp3")
musicGame_successSound = audio.loadSound("BGM/미니게임_최종성공.mp3")
musicGame_failSound = audio.loadSound("BGM/미니게임_최종실패.mp3")
musicGame_middleSound = audio.loadSound("BGM/미니게임_단일문제성공.mp3")
musicGame_touchFail = audio.loadSound("BGM/뾱.wav")
musicGame_systemButton = audio.loadStream("BGM/시스템_버튼클릭.wav")

library_bgMusic = audio.loadStream( "BGM/도서관_게임.mp3" )
library_successSound = audio.loadSound( "BGM/미니게임_최종성공.mp3" )
library_failSound = audio.loadSound( "BGM/미니게임_최종실패.mp3" )
library_middleSound = audio.loadSound("BGM/미니게임_단일문제성공.mp3")
library_mouseClick = audio.loadSound( "BGM/마우스클릭.mp3" )
library_cleanSound = audio.loadSound("BGM/샤라랑.mp3")
library_putBook = audio.loadSound("BGM/뾱.wav")
library_systemButton = audio.loadStream("BGM/시스템_버튼클릭.wav")

successSound = audio.loadSound("BGM/성공.mp3")
failSound = audio.loadSound("BGM/실패.mp3")
clickSound = audio.loadSound("BGM/시스템_버튼클릭.wav")
finalSound = audio.loadSound("BGM/미니게임_최종성공.mp3")

---임시 배경
--local tmepImg = display.newImageRect("image/background.png", display.contentWidth, display.contentHeight)
--tmepImg.x, tmepImg.y = display.contentWidth/2, display.contentHeight/2


font = "font/온글잎 의연체.ttf"


--tmepImg:addEventListener("tap", nextScript)
function listener( event )
    print( "listener called" )
end
--timer.performWithDelay( 1000, listener )

function scriptTextEffect ( event )
	

end




-- event listeners for tab buttons:
local function onFirstView( event )
	composer.gotoScene( "firstMap" )
	--composer.gotoScene("startScreen")
	--composer.gotoScene("building6Start")
	--composer.gotoScene("firstMap")
	--composer.gotoScene("nation_view1")
	--composer.gotoScene("building4Start")
	--composer.gotoScene("startScreen")
	--composer.gotoScene("building8Start")
	--composer.gotoScene("music_end")
	--composer.gotoScene("library_end")
	--composer.gotoScene("card_ending")
	-- composer.gotoScene("mainScene")
	--composer.gotoScene("mainPopTipBook")
	-- composer.gotoScene("startScreen")
end




onFirstView()	-- invoke first tab button's onPress event manually
