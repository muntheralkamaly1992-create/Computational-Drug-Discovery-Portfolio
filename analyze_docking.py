import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("docking_results.csv")
top_hits = df[df["MMGBSA_dG_Bind"] < -50.0].sort_values(by="MMGBSA_dG_Bind")

print("Top Prioritized Candidates:")
print(top_hits[["Compound_ID", "Glide_GScore", "MMGBSA_dG_Bind"]])

plt.figure(figsize=(8, 5))
plt.barh(top_hits["Compound_ID"], top_hits["MMGBSA_dG_Bind"], color="#2b5c8f")
plt.xlabel("Prime MM-GBSA ΔG Bind (kcal/mol)")
plt.title("Top Candidate Compounds Ranked by Binding Free Energy")
plt.gca().invert_yaxis()
plt.tight_layout()
plt.savefig("top_hits_mmgbsa.png", dpi=300)
