Input ← &fras "input.txt"

Parse ← =@#⊜∘⊸≠@\n

Part₁ ← /+≡/×˜∊⊸(≡(⍜⊙≡⊢+⊸(/-≡⊣)) /◇⊂⊕(□⧅₂<) ⊛⊸≡⊢) ⊚
Part₂ ← ÷₂/+≡/×˜∊ ⊸(≡(+⊸(¤⍜⊢¯⇌/-)) ⧅₂<) ⊚
Part₂ ← (
  ⊸(⍜⍉(+⊸(¤⍜⊢¯⇌/-)) ⧅₂<) ⊚
  ⊸(▽⤚˜(≡/×∊♭₂⇡+₁/↥)) # cull points out of the region
  ÷₂/+≡/× ˜∊
)
# it turns out using the mask instead of checking membership in the indices is a whole lot faster
Part₂ ← ÷₂/+ ≡/× ⬚0⊡ ⊸(⍜⍉(+⊸(¤⍜⊢¯⇌/-)) ⧅₂< ⊚)
Part₂ ← /+ ≡/× ⬚0⊡ ⊸(
  ▽⊸(×⊓/>/≥≡°⊟⍉) ⧅₂< ⊚
  ⍜⍉(+⊸(¤⍜⊢¯⇌/-))
)

⊃Part₁ Part₂ Parse Input
