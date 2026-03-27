-----------------------------------------------------------------------------------------
--
-- card_main.lua
--
-----------------------------------------------------------------------------------------

-- show default status bar (iOS)
display.setStatusBar( display.DefaultStatusBar )

-- include Corona's "widget" library
local widget = require "widget"
local composer = require "composer"

font = "font/온글잎 의연체.ttf"

-- event listeners for tab buttons:
local function onFirstView( event )
    font = "font/온글잎 의연체.ttf"
	composer.gotoScene( "card_game" )
end


onFirstView()	-- invoke first tab button's onPress event manually
