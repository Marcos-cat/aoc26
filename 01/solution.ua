Input ← &fras "input.txt"

Parse ← ⊏⍖°▽⍆ ⊜⋕⊸≠@\n

Part₁ ← /×↙₃
Part₂ ← /×↙₋₃

⊃Part₁ Part₂ Parse Input
