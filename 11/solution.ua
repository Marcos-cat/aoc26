# Experimental!
Input ← &fras "sample.txt"

Parse ← (
  ⊜□⊸≠@\n
  ≡◇(
    ⍡(⊙⊓(⋉"<>"°¤|⋕) ⍩°$"_ if acc _ _"|⊙(0 ∞))
    ⍡(1 ⋕⍩°$"acc = _ - acc"|0 ⋕⍩°$"acc = acc + _")
  )

  ⊃(⋅⋅⊙∘|⊙⊙⋅◌)
)

Reverse ← (
  ∩⌞₂⊸⨬<> ⊙⊙⊸(⨬-˜-)
)

Part₁ ← ∧(⨬⋅⋅∘(⨬+˜-) ⨬<> ⊙⊙◡⋅⋅∘) ⊙⊙⊙⊙(2026)
# Part₂ ← ⧻◴ ∧(⊂⊓(▽|▽¬) ∩⌞₂⊸⨬<> ⊙⊙⊸(⨬-˜-)) ∩₄(∘) ⊙⊙⊙⊙(¤2026) ∩₄⇌
Part₂ ← Reverse ∩₄⊢ ⊙⊙⊙⊙(¤[2026 2026]) ∩₄⇌

◌⊃Part₁ Part₂ Parse Input
