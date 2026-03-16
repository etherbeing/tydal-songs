:set -XOverloadedStrings

import Sound.Tidal.Context
import System.IO.Unsafe

:{
let tidal =
      unsafePerformIO $
        startStream
          (defaultConfig {cFrameTimespan = 1 / 20})
          [ ( superdirtTarget
                { oLatency = 0.1
                , oAddress = "127.0.0.1"
                , oPort = 57120
                }
            , [superdirtShape]
            )
          ]
    d1 = streamReplace tidal 1
    d2 = streamReplace tidal 2
    d3 = streamReplace tidal 3
    d4 = streamReplace tidal 4
    d5 = streamReplace tidal 5
    d6 = streamReplace tidal 6
    d7 = streamReplace tidal 7
    d8 = streamReplace tidal 8
    d9 = streamReplace tidal 9
    hush = streamHush tidal
    list = streamList tidal
    mute = streamMute tidal
    unmute = streamUnmute tidal
    once = streamOnce tidal
    asap = once
    resetCycles = streamResetCycles tidal
    setcps = asap . cps
    setbpm = asap . cps . (/ 120)
:}
