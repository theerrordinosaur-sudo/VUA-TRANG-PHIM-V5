# Ép dùng Cycles CPU, tận dụng mọi nhân; tuỳ chọn ghi đè samples (tham số sau "--").
import bpy
import sys

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
samples = ""
if "--samples" in argv:
    i = argv.index("--samples")
    samples = argv[i + 1] if i + 1 < len(argv) else ""

for sc in bpy.data.scenes:
    sc.render.engine = "CYCLES"
    sc.cycles.device = "CPU"
    sc.render.threads_mode = "AUTO"
    if samples.strip().isdigit():
        sc.cycles.samples = int(samples)

print(f"[cloud] Cycles CPU, samples={bpy.context.scene.cycles.samples}")
