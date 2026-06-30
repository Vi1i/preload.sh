"""Example chart: clean vs. incremental CMake build times.

Run by scripts/gen-diagrams.sh; writes static/diagrams/build-times.svg.
Use transparent=True so the chart reads on both the light and dark themes.
"""
import matplotlib as mpl
import matplotlib.pyplot as plt

# Deterministic output so the CI gen-check (git-diff) is stable: fixed element
# id salt, and no embedded render timestamp. Text is already emitted as paths,
# so the SVG is font-independent across platforms.
mpl.rcParams["svg.hashsalt"] = "preload.sh"

ACCENT = "#9a3b16"  # site accent; legible on both --bg light and dark

fig, ax = plt.subplots(figsize=(6, 3))
ax.bar(["clean", "incremental"], [42.0, 3.1], color=ACCENT)
ax.set_ylabel("seconds")
ax.spines[["top", "right"]].set_visible(False)

fig.savefig(
    "static/diagrams/build-times.svg",
    transparent=True,
    bbox_inches="tight",
    metadata={"Date": None},  # omit the render timestamp -> reproducible
)
