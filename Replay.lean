module

import Lean
import Lean.Replay

/-!
Recheck the project declarations using Lean's kernel in an environment
containing just the external dependencies. This uses the same Lean kernel.
-/

open Lean

private def proofModule (n : Name) : Bool := (`Sixth).isPrefixOf n || n == `Solution

private def results : List Name :=
  [`Sixth.SO6_eq, `Sixth.value_formula, `Sixth.best_iff, `Sixth.unique_best,
   `Sixth.maximum, `Sixth.attained, `Sixth.maximizer_iff, `Sixth.unique_maximizer,
   `Sixth.minimum, `Sixth.attained_minimum, `Sixth.small_order,
   `SixthSombor.unique_hub_count, `SixthSombor.maximum, `SixthSombor.attained,
   `SixthSombor.unique_maximizer, `SixthSombor.minimum,
   `SixthSombor.attained_minimum, `SixthSombor.small_order]

public def main : IO Unit := do
  initSearchPath (← findSysroot)
  let root := `Solution
  -- The private part subsumes the public interface and retains the actual proof terms.
  let full ← importModules #[{ module := root }] {} (level := .private)
  let mut decls : Std.HashMap Name ConstantInfo := {}
  let mut deps : NameSet := {}
  let mut count := 0
  for mod in full.header.modules, data in full.header.moduleData do
    if mod.module == `Challenge then throw <| IO.userError "Solution depends on Challenge"
    if !proofModule mod.module then continue
    unless mod.hasData && mod.importAll && data.isModule do
      throw <| IO.userError s!"Missing full module data for {mod.module}"
    count := count + 1
    for imp in data.imports do
      if !proofModule imp.module then deps := deps.insert imp.module
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then
        throw <| IO.userError s!"Unsupported declaration {ci.name}"
      if let .axiomInfo _ := ci then
        throw <| IO.userError s!"Project axiom {ci.name}"
      decls := decls.insert ci.name ci
  let imports := deps.toList.toArray.map fun n => ({ module := n } : Import)
  let base ← importModules imports {} (level := .private)
  for mod in base.header.moduleNames do
    if proofModule mod then throw <| IO.userError s!"Unexpected project import {mod}"
  IO.println s!"Project modules: {count}. Distinct declarations: {decls.size}."
  IO.println "Replaying declarations in a fresh dependency environment..."
  let checked ← base.toKernelEnv.replay decls
  for (n, _) in decls do
    unless (checked.find? n).isSome do throw <| IO.userError s!"Missing after replay: {n}"
  for n in results do
    unless decls.contains n && (checked.find? n).isSome && !base.contains n do
      throw <| IO.userError s!"Failed to replay {n}"
    IO.println s!"  OK  {n}"
  IO.println "Kernel replay passed."
