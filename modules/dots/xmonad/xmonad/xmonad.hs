import XMonad
import XMonad.Util.EZConfig (additionalKeysP)
import XMonad.Layout.Spacing
import XMonad.Hooks.DynamicLog
import XMonad.Hooks.StatusBar
import XMonad.Hooks.ManageDocks
import XMonad.Util.SpawnOnce (spawnOnce)

customLayoutHook = avoidStruts $ spacingWithEdge 3 $ layoutHook def

customXmobarPP :: PP
customXmobarPP = def
    { ppCurrent = xmobarColor "#0db9d7" ""
    , ppHidden =  xmobarColor "#a9b1d6" ""
    , ppHiddenNoWindows = xmobarColor "#444b6a" ""
    }

customStatusbar = statusBarProp "xmobar" (pure customXmobarPP)

customKeys = 
    [ ("M-<Return>", spawn "alacritty")
    , ("M-d", spawn "rofi -show drun")
    , ("M-S-r", spawn "xmonad --recompile" >> spawn "xmonad --restart")
    , ("M-q", kill)
    , ("<XF86AudioRaiseVolume>", spawn "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+")
    , ("<XF86AudioLowerVolume>", spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
    , ("<XF86AudioMute>",        spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
    , ("<XF86AudioMicMute>",     spawn "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
    , ("<XF86MonBrightnessUp>",   spawn "brightnessctl set +5%")
    , ("<XF86MonBrightnessDown>", spawn "brightnessctl set 5%-")
    ]

main = xmonad $ withEasySB customStatusbar defToggleStrutsKey $ def
    { modMask = mod4Mask
    , terminal = "alacritty"
    , borderWidth = 2
    , normalBorderColor = "#444b6a"
    , focusedBorderColor = "#ad8ee6"
    , layoutHook = customLayoutHook
    }
    `additionalKeysP` customKeys
