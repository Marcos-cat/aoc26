Input ← &fras "input.txt"

Parse ← ⍚(⋉".#@S" ⊜∘⊸≠@\n) °/$"_\n\n_"

Part₁ ← /×≡◇(
  ⊜∘⊃(×⊃¬\+/×|⍉)
  /+≡(-₁⧻⊢path(▽⤚⬚0⊡+A₂¤ ⊙◌|≍) ⊃(⊢⊚=2|⊢⊚=3|≠1))
)

HeuristicMap ← (
  ⊃(⊚≠1|⊚=3|≠1)
  ⬚0⌝⊡⟜≡⌟₂(-₁⧻⊢path(▽⤚⬚0⊡+A₂¤⊙◌|˜∊))
)
Part₂ ← (
  /×wait≡◇pool(
    ⊃(⊚=2|⊚=3|≠1|HeuristicMap)
    -₁⧻⊢path(⨬₂¬⊃(⤚⬚0⊡⊞+A₂|¤) ⊙⋅⊙◌|≍⊙⊙⋅◌|/↥⊡ ⊙⋅⋅∘)
  )
)

⍜now⊃Part₁ Part₂ Parse Input
