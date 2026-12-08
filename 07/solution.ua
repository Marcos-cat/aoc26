# Experimental!
Input ← &fras "input.txt"

|Rel {D A} |Abs {A} |Mid {A B}

Parse ← ⊜□⊸≠@\n

Parse₁ ← ⍚⍡(
  ⊙(Abs⊟∩⋕)⍩°$"_ is at _,_"
| ⊙(Rel ⊟∩⋕)⍩°$"_ is _,_ from _"
| ⊙(Mid)⍩°$"_ is between _ and _"
)

# Pos ? Id Ids Instrs
Pos ← |3 (
  ⊸₂(⊏˜⋉□)
  ◇⍡(
    ⊙⋅◌ ⍩Abs.A
  | +⊙Pos ⍩⊃Rel.D Rel.A
  | ÷₂+ ∩⌟₂Pos ⍩⊃Mid.A Mid.B
  )
)

Part₁ ← Pos "SHOVEL" Parse₁

Parse₂ ← ≡◇⊃(□⊜□⊸±|⍡(⊟∩⋕⍩°$"_,_"|0_0)▽⊸∊⊂"+-,"+@0⇡10)

M ← ⊞(/+×)⍉
Part₂ ← (
  Parse₂
  ⊸(◴/◇⊂)
  ⟜(
    ⬚0≡⌞◇(⬚0⌝⊏⟜(◇∘˜⊏{¤1 1_¯1 2_¯1_¯1}-₁⧻)⋉)
    ⁅M⟜(⌝M M⊸⍉)
  )
  ⊏˜⋉□"X"
)

⊃Part₁ Part₂ Parse Input
