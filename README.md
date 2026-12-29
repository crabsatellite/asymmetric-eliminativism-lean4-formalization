> **Archived:** This earlier Lean 4 (`v4.30.0-rc2`) repository is superseded by the current paper edition's `v4.34.1` formalization at https://github.com/CrabResearch/asymmetric-eliminativism-lean4.

# What disagreement settles

[Is an LLM Conscious? Asymmetric Eliminativism and the Choice of a Test](https://doi.org/10.5281/zenodo.20041561)

# Voting and decision rules

The file CountRules.lean uses Std alone. Install the Lean version pinned in lean-toolchain with elan. In this directory run

    lean --trust=0 CountRules.lean

The four statements are CountRules.mixed_count, odd_count, tied_count and same_actions. The first three begin with count rules. The last proves equality of achievable actions on the graph of f by two pointwise constructions. No data on consciousness or participants are used. The expected-loss statement follows by substituting the same actions in the text. The paper makes no formal claim about the philosophical applications or the efficacy of the proposed study.

The older conditional encoding in the separate repository concerns an earlier argument. It does not prove the count characterization in this file.

## Earlier conditional development

The AsymmetricEliminativism directory and the Lake target with that name concern the earlier conditional model. The hypothesis about admissible warrants is an input to that model. It cannot exclude an anonymous majority rule on its own. For the present paper run the direct Lean command above. The count file has no Mathlib dependency.

