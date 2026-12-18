# The top button beside the crown (gpio-keys, BTN_8 = scan code 264).
#
# The stock key layout (vendor/usr/keylayout/gpio-keys.kl, found before ours) maps it to STEM_PRIMARY without the WAKE
# flag, and AOSP 11 doesn't count STEM_PRIMARY as a wake key (KeyEvent.isWakeKey): the stock Wear OS made it wake in its
# own framework. Android's input device configuration can name the device's key layout (keyboard.layout); the stock
# vendor partition has no gpio-keys.idc, so this one applies and names ours, the same key with WAKE.
keyboard.layout = secondos-gpio-keys
