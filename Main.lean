import VersoManual
import OrderAlgebra

open Verso.Genre Manual
open Verso.Output Html

-- The icon of the browser tab (an SVG, inline as a data URL)
def favicon : String :=
  "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCA2NCA2NCI+PHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjU2IiBoZWlnaHQ9IjU2IiByeD0iMTIiIGZpbGw9IiNmZGZhZjMiIHN0cm9rZT0iIzJiM2E1NSIgc3Ryb2tlLXdpZHRoPSI0Ii8+PGcgZmlsbD0iIzJiM2E1NSI+PGNpcmNsZSBjeD0iMTkiIGN5PSIxOSIgcj0iNiIvPjxjaXJjbGUgY3g9IjQ1IiBjeT0iMTkiIHI9IjYiLz48Y2lyY2xlIGN4PSIzMiIgY3k9IjMyIiByPSI2Ii8+PGNpcmNsZSBjeD0iMTkiIGN5PSI0NSIgcj0iNiIvPjxjaXJjbGUgY3g9IjQ1IiBjeT0iNDUiIHI9IjYiLz48L2c+PC9zdmc+Cg=="

def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .no
  emitHtmlMulti := .immediately
  -- One page per world.
  htmlDepth := 1
  -- (as an app on the home screen of a phone, without the bars of the browser: the manifest, and for
  -- iOS its own tags; the files are in OrderAlgebra/img/app, copied to img/ with the site)
  extraHead := #[
    html%{<link rel="icon" type="image/svg+xml" href={favicon}/>},
    html%{<link rel="manifest" href="img/app/manifest.json"/>},
    html%{<link rel="apple-touch-icon" href="img/app/icon-180.png"/>},
    html%{<meta name="mobile-web-app-capable" content="yes"/>},
    html%{<meta name="apple-mobile-web-app-capable" content="yes"/>},
    html%{<meta name="apple-mobile-web-app-title" content="Algebra"/>},
    html%{<meta name="apple-mobile-web-app-status-bar-style" content="default"/>},
    html%{<meta name="theme-color" content="#fcfbfc"/>}]

def main := manualMain (%doc OrderAlgebra) (config := config)
