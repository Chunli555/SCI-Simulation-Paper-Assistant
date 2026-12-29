# SCI Simulation Paper Assistant

A Codex skill for turning engineering simulation results into a traceable manuscript. It connects each reported result to a simulation case, a source file and a figure or table.

## Install

[Download the repository ZIP](https://github.com/Chunli555/SCI-Simulation-Paper-Assistant/archive/refs/heads/main.zip), extract it and copy the **sci-simulation-paper** folder into `~/.codex/skills/` (Windows: `%USERPROFILE%\.codex\skills\`). Keep the folder name and its subdirectories intact. Start a new Codex session in your research project.

## Try it

> Use $sci-simulation-paper to inventory the simulation cases in this project. Draft an English outline, identify missing controls and map each proposed figure to its source data. Do not run the solver yet.

> 使用 $sci-simulation-paper 核对本项目全部工况，建立论文框架，按证据整理 40 篇文献，完成 MATLAB 回代检查、英文写作和模拟评审。单独列出证据不足的结论。

The workflow instructions are in Chinese. The default outputs are English manuscript text and Chinese progress reports. You can request a single stage or a full draft.

## What's included

- [Manuscript workflow](sci-simulation-paper/SKILL.md) covering the research question, evidence, writing and review.
- [Literature matrix](sci-simulation-paper/assets/matrix.csv) and [figure guidance](sci-simulation-paper/references/design.md) for a 40-study review, grouped evidence table and consistent contour plots.
- [MATLAB data guide](sci-simulation-paper/references/data.md) for paired error metrics and case-level checks.
- [Ring chart generator](sci-simulation-paper/scripts/ring_chart.m) for exporting editable vector PDF and PNG figures.

## MATLAB smoke test

From the repository root, run in MATLAB (tested with R2024a):

```matlab
addpath('sci-simulation-paper/scripts')
selftest
```

The test uses synthetic data, prints a temporary output path and reports `PASS` on success. For aligned observations, use `check_pairs('pairs.csv','metrics.csv')` with this CSV header:

```csv
case_id,quantity,unit,role,sample,reference,prediction
```

The metric script compares supplied pairs. Recomputing predictions requires the governing equations, parameters and loading history for your model. Keep calibration, back-calculation, held-out predictions and independent experiments separate.

## Scope

Bring your own simulation data, solver access and literature sources. Additional writing and review skills are optional and installed separately. Verify references, technical claims, permissions and journal disclosure requirements before submission. The example images illustrate layouts only.

## License

[MIT](LICENSE)
