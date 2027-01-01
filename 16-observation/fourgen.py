from rot import build
T=build(4)
with open("Four.lean","w") as f:
    f.write("""import Init
namespace Four
set_option maxRecDepth 5000
set_option maxHeartbeats 5000000
def gate : Nat → Nat × Nat × Nat
""")
    for i,(o,a,b) in enumerate(T):f.write(f"  | {i} => ({o},{a},{b})\n")
    f.write("  | _ => (0,103,103)\n"+open("Four.inc").read())
