import XMonad
--[https://hackage.haskell.org/package/xmonad]
import XMonad.Util.EZConfig (additionalKeysP)
--[https://hackage.haskell.org/package/xmonad-utils]
import XMonad.Layout.Spacing

holymolee = spacingWithEdge 3 $ layoutHook def

meow = [("M-<Return>", spawn "alacritty")
         ,("M-f", spawn "firefox")
         ,("M-e", spawn "emacs")
         ]

main = xmonad $ def
  { modMask = mod4Mask
  , terminal = "kitty"
  , borderWidth = 1
  , normalBorderColor = "dark red"
  , focusedBorderColor = "orange"
  , layoutHook = holymolee
  }`additionalKeysP` meow
