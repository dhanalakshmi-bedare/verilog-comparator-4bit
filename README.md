# Verilog 4-bit Comparator

Unsigned compare of `a` and `b`. Outputs `eq`, `gt`, and `lt`.

## Simulate (Icarus Verilog)

```powershell
iverilog -o sim comparator4.v tb_comparator4.v
vvp sim
```

Expect `ALL TESTS PASSED`.
