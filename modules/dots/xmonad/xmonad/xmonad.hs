import XMonad
import XMonad.Util.EZConfig (additionalKeysP)
import XMonad.Layout.Spacing
import XMonad.Hooks.DynamicLog
import XMonad.Hooks.StatusBar
import XMonad.Hooks.ManageDocks
import XMonad.Hooks.EwmhDesktops (ewmh, ewmhFullscreen)
import XMonad.Util.SpawnOnce (spawnOnce)
import XMonad.Layout.NoBorders (noBorders)
import XMonad.Layout.MultiToggle (mkToggle, single, Toggle(..))
import XMonad.Layout.MultiToggle.Instances (StdTransformers(NBFULL))

customLayoutHook = mkToggle (single NBFULL) $ avoidStruts $ spacingWithEdge 3 $ layoutHook def

customStartupHook :: X ()
customStartupHook = do
    spawnOnce "xset s 300"
    spawnOnce "xset +dpms dpms 0 0 600"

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
    , ("M-f", sendMessage (Toggle NBFULL))
    , ("M-S-r", spawn "xmonad --recompile" >> spawn "xmonad --restart")
    , ("M-q", kill)
    , ("M-S-l", spawn "xset s activate")
    , ("<XF86AudioRaiseVolume>",spawn "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+")
    , ("<XF86AudioLowerVolume>",spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
    , ("<XF86AudioMute>",spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
    , ("<XF86AudioMicMute>",spawn "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
    , ("<XF86MonBrightnessUp>",spawn "brightnessctl set +5%")
    , ("<XF86MonBrightnessDown>",spawn "brightnessctl set 5%-")
    ]

main = xmonad $ ewmhFullscreen $ ewmh $ withEasySB customStatusbar defToggleStrutsKey $ def
    { modMask = mod4Mask
    , terminal = "alacritty"
    , borderWidth = 2
    , normalBorderColor = "#444b6a"
    , focusedBorderColor = "#ad8ee6"
    , layoutHook = customLayoutHook
    }
    `additionalKeysP` customKeys
