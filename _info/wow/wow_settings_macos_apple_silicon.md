## settings to improve fps apple silicion

WTF/Config.wtf

create a macro with these
we must set this in macos because of the apple silicon bug that makes some cores sleep

this will give us a tiny fps counter in the foreground that keeps the metal renderer awake and at 100% GPU

```
launchctl unsetenv MTL_HUD_SCALE_FACTOR
launchctl setenv MTL_HUD_ENABLED 1
launchctl setenv MTL_HUD_ALIGNMENT bottomright
launchctl setenv MTL_HUD_ELEMENTS fps
launchctl setenv MTL_HUD_SCALE 0.1
```

```
# first macro
/console targetFPS 0
/console maxFPS 117
/console useTargetFPS 0
/console useMaxFPS 1
/console gxMTBeginDraw 1
/console gxMTPrepass 1
/console gxMTOpaque 1
/console gxMTShadow 1
/console gxMTAlpha 1
/console gxMaxFrameLatency 2

# second macro
/console GxApi MTL
/console RenderScale 0.75
/console vsync 1
/console ResampleAlwaysSharpen 1
/console GxWindowedResolution 2254x1268
/reload

```

```
SET targetFPS "0"
SET maxFPS "117"
SET useTargetFPS "0"
SET useMaxFPS "1"
SET gxMTBeginDraw "1"
SET gxMTPrepass "1"
SET gxMTOpaque "1"
SET gxMTShadow "1"
SET gxMTAlpha "1"
SET GxApi "MTL"
SET gxMaxFrameLatency "2"

SET RenderScale "0.75"
SET vsync "1"
SET ResampleAlwaysSharpen "1"

# for built int display
SET GxWindowedResolution "2254x1268"
```
