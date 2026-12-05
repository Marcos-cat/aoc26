# Experimental!
Input ← ↘₋₁&fras "input.txt"

|Add [N] |Mul [N] |Div [N] |Rep [N M] |Oct [] |Bksp []

Parse ← ⊜(
  □⍡(Add⍩⋕|Mul⋕⍩⌝⊂@*|Div⋕⍩⌝⊂@/|Rep∩⋕⍩°$"_->_"|Oct⍩°"oct"|Bksp⍩°"bksp")
)¬⊸∊"[ ]"

Do ← ⨬₂⊸≥1e4⊸⍡(
  +⊙×₁₀ ⍩°Add
| × ⍩°Mul
| ⌊÷ ⍩°Div
| ≡⍜⊙⊙⊥₁₀(⨬₂ ⊸∪⌟≠∘ ⊙⊙⍜⬚0⊢∘) ⍩°Rep
| °⊥₁₀⊥₈ ⍩°Oct
| ⌊÷₁₀ ⍩°Bksp
)

Part₁ ← /+◴/◇⊂⍚⌟(≡(∧◇Do⊙0) ⧅⋅⋅1) 1_2_3
Part₂ ← /+⍥⊸˜(⍆◴♭⊞◇Do) ∞ [0]

BFS!  ← /+⋅⊙◌ ⍥⊸(⟜⊂ ⊸(▽¬⤚˜∊) ◴♭≡⌟◇Do ⤙⊙⊙◌) ^ 0 []
Part₁ ← BFS!3
Part₂ ← BFS!∞

⊃Part₁ Part₂ Parse Input
