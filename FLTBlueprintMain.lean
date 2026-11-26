import VersoManual
import VersoBlueprint.PreviewManifest
import FLTBlueprint

open Verso Doc
open Verso.Genre Manual

-- Capture checks the transitive Lean dependencies of the whole blueprint.
set_option maxHeartbeats 4000000 in
def main (args : List String) : IO UInt32 :=
  Informal.PreviewManifest.blueprintMainWithPreviewData
    (%doc FLTBlueprint)
    args
    (extensionImpls := by exact extension_impls%)
    (config := { htmlDepth := 1 })
