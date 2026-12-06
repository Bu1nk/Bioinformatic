python
from pathlib import Path

from pymol import cmd

source = Path("results/tmalign/F1795617954802276.pdb")
lines = source.read_text(encoding="ascii").splitlines()
atoms = [line for line in lines if line.startswith(("ATOM  ", "HETATM"))]
chains = {line[21] for line in atoms if line.startswith("ATOM  ")}
if chains != {"A", "B"}:
    raise ValueError(f"Expected chains A and B, got {sorted(chains)}")

cmd.read_pdbstr("\n".join(atoms) + "\nEND\n", "tm_align")
cmd.hide("everything", "tm_align")
cmd.show("cartoon", "tm_align")
cmd.set_color("esmfold_blue", [0.10, 0.48, 0.90])
cmd.set_color("rf2_orange", [0.95, 0.43, 0.15])
cmd.color("esmfold_blue", "tm_align and chain A")
cmd.color("rf2_orange", "tm_align and chain B")
cmd.bg_color("white")
cmd.orient("tm_align")
cmd.zoom("tm_align", 4)

output = Path("results/visualization")
output.mkdir(parents=True, exist_ok=True)
cmd.save(str(output / "alignment.pse"))
cmd.png(str(output / "alignment.png"), width=1600, height=1200, ray=1)
python end
