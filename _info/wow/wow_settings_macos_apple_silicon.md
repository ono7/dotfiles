## settings to improve fps apple silicion

WTF/Config.wtf

create a macro with these

```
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
