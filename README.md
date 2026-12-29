<div align="center">

# SCI Simulation Paper Assistant

**工程仿真论文助手 · A Codex skill for engineering research**

从工况清单到英文论文，让每个关键数值都能追溯到原始数据。  
Trace each reported result back to a simulation case, a source file and a figure.

[![License: MIT](https://img.shields.io/badge/License-MIT-26765A)](LICENSE)
[![MATLAB tested R2024a](https://img.shields.io/badge/MATLAB-tested%20R2024a-B45223)](sci-simulation-paper/scripts/selftest.m)
[![Codex Skill](https://img.shields.io/badge/Codex-Skill-253C4A)](sci-simulation-paper/SKILL.md)

[中文指南](#zh)　·　[English guide](#en)　·　[安装 / Install](#install)　·　[MATLAB](#matlab-test)　·　[下载 ZIP / Download](https://github.com/Chunli555/SCI-Simulation-Paper-Assistant/archive/refs/heads/main.zip)

</div>

> [!IMPORTANT]
> **通过 Codex 调用本机 MATLAB 前**，请先在电脑上安装并激活 MATLAB，再安装 MATLAB MCP Server，并在 Codex 中配置、启用该服务。[查看连接检查步骤](#install)  
> **Before using local MATLAB through MCP in Codex**, install and activate MATLAB on your computer, then install MATLAB MCP Server and enable it in Codex. [Check your connection](#install)

## 效果展示 · Gallery

<table>
<tr>
<th width="48%">01　多尺度研究流程图<br>Multiscale study design</th>
<th width="52%">02　文献证据矩阵<br>Literature evidence matrix</th>
</tr>
<tr>
<td align="center" valign="middle"><a href="sci-simulation-paper/assets/ring.png"><img src="sci-simulation-paper/assets/ring.png" width="100%" alt="老化氯丁橡胶循环响应研究的双环图，内圈假设与外圈数值检验逐一对应 / Assumptions paired with numerical tests across three scales"></a></td>
<td align="center" valign="middle"><a href="sci-simulation-paper/assets/table.png"><img src="sci-simulation-paper/assets/table.png" width="100%" alt="按证据、机制和尺度检查分组的循环橡胶研究对比表 / Cyclic rubber studies grouped by evidence, mechanisms and scale checks"></a></td>
</tr>
<tr>
<td valign="top">从内圈假设读到外圈检验，沿外弧区分网络、单胞与试样尺度。<br><br>Follow each arrow from a modeling assumption to the test that could challenge it.<br><br><a href="sci-simulation-paper/scripts/ring_chart.m">MATLAB 绘图脚本 · Chart script</a></td>
<td valign="top">按列比较研究所用证据、覆盖机制和验证范围，末行定位本文工作。<br><br>Read down a column to compare evidence across studies, then check the final row for the proposed contribution.<br><br><a href="sci-simulation-paper/assets/matrix.csv">CSV 表格模板 · Matrix template</a></td>
</tr>
</table>

*点击图片查看大图。两图为原始版式参考，图中的数据、引文和符号需按实际项目重新核实。*  
*Click either image to enlarge. These are design references. Verify the data, citations and symbols for your own study.*

<a id="zh"></a>

## 中文指南

适用于已有求解结果、实验曲线或论文草稿的工程研究。可以从一个问题开始，例如“哪些工况还缺收敛证据？”，也可以按阶段完成整篇英文稿。

### 功能亮点

| 阶段 | 如何使用 | 交付内容 |
| --- | --- | --- |
| 研究设计 | 对照最接近的研究，明确基线、待检验机制和可能推翻解释的结果 | 章节框架、候选创新点、图表计划 |
| 工况核查 | 逐一记录模型版本、单位、网格、时间步和收敛状态，标出缺失、失败及重复运行 | 工况台账、排除理由、补充材料索引 |
| 文献综述 | 以 40 篇核心研究为目标，核对 DOI、原文位置和适用条件，按争议组织综述 | 可追溯的证据清单、综述后的 Table 1 |
| MATLAB 复核 | 区分回代、标定、留出预测和独立实验，按工况统计误差 | 偏差、MAE、RMSE、最大绝对误差和极差归一化 RMSE |
| 科研绘图 | 将假设与检验配对，核对可比云图的截面、时刻、单位及色标 | 双环图 PDF 与 PNG、云图核查清单 |
| 英文写作与评审 | 先起草有依据的段落，再润色、核对数字与因果措辞，按严重度处理模拟审稿意见 | 英文稿、Highlights、修订对照及未决问题 |

### 三个可直接复制的案例

**1 · 仿真尚未跑齐，先确定论文结构**

```text
使用 $sci-simulation-paper 检查当前项目的模型、求解日志和结果目录。
输出 cases.csv 和 outline.md。按章节列出研究问题、关键对照、可用图表和缺失证据。
只读取已有文件，先不启动求解器。把失败工况与尚未运行的工况分开列出。
```

**2 · 老化橡胶循环加载，检查回代结果**

```text
使用 $sci-simulation-paper 分析本项目的循环加载数据。
按试件、圈次和加载方向对齐曲线，比较峰值应力与闭合滞回环面积。
依据已有本构方程和参数用 MATLAB 回代，分开报告标定与留出工况。
如果缺少方程或独立实验，请明确哪些结论还不能验证。
```

**3 · 从文献矩阵到英文稿修订**

```text
使用 $sci-simulation-paper 围绕现有研究问题整理 40 篇可核实的原始研究。
在综述后插入 Table 1，逐项记录符号依据，未核实的内容标为问号。
对照矩阵修订英文引言和 Highlights，再模拟审稿，列出页节、问题、证据与改法。
如可核实文献不足，报告实际篇数及检索缺口。
```

<a id="en"></a>

## English guide

Start with solver outputs, experimental curves or a draft manuscript. Ask for one focused check or work through the paper in stages. The skill instructions are in Chinese. Request English progress reports if you prefer them.

### What you can do

| Stage | Research task | Expected output |
| --- | --- | --- |
| Study design | Compare the closest prior work, define a baseline and identify a result that would challenge the proposed mechanism | Outline, candidate contributions and figure plan |
| Case audit | Track model versions, units, meshes, time steps, convergence and reruns | Case inventory, exclusions and supplementary index |
| Literature review | Target 40 relevant studies, verify sources and record the passage supporting each classification | Evidence ledger and Table 1 after the review |
| MATLAB checks | Separate back-calculation, calibration, held-out predictions and independent experiments | Bias, MAE, RMSE, maximum absolute error and range-normalized RMSE |
| Figures | Pair assumptions with numerical tests and check that contour panels share comparable sections, times, units and color scales | PDF and PNG ring chart, plus a contour review checklist |
| Writing and review | Draft from verified results, edit the prose and check numerical and causal claims | English manuscript, highlights, simulated review and revision log |

### Example prompts

**1 · Plan a paper while simulations are still running**

```text
Use $sci-simulation-paper to inspect the model files, solver logs and results.
Create cases.csv and outline.md. Map each research question to a control,
a figure and any missing evidence. Separate failed runs from pending cases.
Do not launch the solver or modify the source files.
```

**2 · Check cyclic loading predictions**

```text
Use $sci-simulation-paper to align the curves by specimen, cycle and loading
direction. Compare peak stresses and closed-loop areas. Recompute the response
in MATLAB using the supplied constitutive law and parameters. Report calibration
and held-out errors separately. Flag any missing equations or experimental data.
```

**3 · Turn a literature matrix into a manuscript revision**

```text
Use $sci-simulation-paper to review up to 40 verified primary studies.
Place Table 1 after the review and trace each symbol to its source.
Mark unknowns with a question mark and report any shortfall.
Revise the Introduction and Highlights, then provide a simulated review
with section references, evidence and concrete changes.
```

<a id="install"></a>

## 安装方法 · Installation

### 使用前准备 · Prerequisites

使用 Codex 通过 MCP 自动运行 MATLAB 分析、回代和绘图前，请依次完成以下步骤。  
Complete these steps before asking Codex to run MATLAB analyses, back-calculations or plots through MCP.

1. **本机 MATLAB · Local MATLAB**  
   在电脑上安装并激活 MATLAB，确认可以独立启动并运行 `version`。  
   Install and activate MATLAB on your computer. Launch it and run `version`.
2. **配置 Codex · Configure Codex**  
   按 [MathWorks 官方指南](https://github.com/matlab/matlab-mcp-server) 安装 MATLAB MCP Server，在 Codex 中添加并启用该服务，使其连接本机 MATLAB。安装本 Skill 不会自动安装 MATLAB 或配置 MCP。  
   Follow the [MathWorks installation guide](https://github.com/matlab/matlab-mcp-server), then add and enable the server in Codex for your local MATLAB installation. Installing this skill does not install MATLAB or configure MCP.
3. **验证连接 · Verify the connection**  
   在新的 Codex 会话中发送下方提示，确认工具返回实际版本号和计算结果 `4`。若连接失败，先检查服务状态和 MATLAB 路径。  
   Send this prompt in a new Codex session. Check for the actual MATLAB version and the result `4`. If the connection fails, check the server status and MATLAB path.

   ```text
   请通过 MATLAB MCP 在本机 MATLAB 中执行 version 和 2+2，返回实际输出。若工具不可用，请说明原因。
   Use MATLAB MCP to run version and 2+2 in local MATLAB. Return the actual output or report a connection failure.
   ```

**适用范围 · Scope**  
仅使用论文框架、文献整理和英文润色功能时，无需 MATLAB 或 MCP。在 MATLAB 内手动运行下方自检也无需 MCP。研究数据、求解器和文献访问权限需自行准备。  
Outlining, literature review and manuscript editing work without MATLAB or MCP. Running the self-test manually in MATLAB does not require MCP. Supply your own research data, solver access and literature access.

### A · ZIP 下载 / Download ZIP

1. [下载最新版 / Download the latest ZIP](https://github.com/Chunli555/SCI-Simulation-Paper-Assistant/archive/refs/heads/main.zip) 并解压。Extract the archive.
2. 只复制内层 **`sci-simulation-paper`** 文件夹，保留全部子目录。Copy that entire inner folder into your skills directory. If an older copy exists, back it up first.
3. 核对下列路径，确保没有多套一层文件夹。Check that the entry file is exactly here.

| 系统 / OS | 安装后入口 / Installed entry file |
| --- | --- |
| Windows | `%USERPROFILE%\.codex\skills\sci-simulation-paper\SKILL.md` |
| macOS / Linux | `~/.codex/skills/sci-simulation-paper/SKILL.md` |

若自定义了 `CODEX_HOME`，请使用其下的 `skills` 目录。If you set `CODEX_HOME`, use its `skills` directory instead.

### B · Git 克隆 / Clone with Git

```bash
git clone https://github.com/Chunli555/SCI-Simulation-Paper-Assistant.git
```

进入克隆目录，按上方第 2–3 步复制并检查文件。From the cloned repository, follow steps 2–3 above.

**确认安装 · Verify installation**  
在研究项目中打开新的 Codex 会话，输入下方提示。确认助手能说明预期输入和输出后，再开始处理数据。  
Start a new Codex session in your research project. Try this read-only prompt before processing data.

```text
Use $sci-simulation-paper to list the inputs and outputs of the case audit.
Do not modify files or start a solver.
```

<a id="matlab-test"></a>

## MATLAB 自检与数据格式 · MATLAB test and data format

在解压或克隆后的仓库根目录运行以下命令。自检使用合成数据，检查误差计算、重复采样点拦截及两种图形格式的导出。  
Run the following from the repository root in MATLAB. The synthetic test checks error metrics, duplicate rejection and figure export.

```matlab
addpath('sci-simulation-paper/scripts')
selftest
```

成功时会打印临时目录和 `PASS`。在该目录查看 `result.csv`、`demo.pdf` 和 `demo.png`。  
Look for a temporary directory and `PASS` in the console. Open the three files there to inspect the results.

<details>
<summary><strong>用自己的数据计算误差 · Compute metrics from your own data</strong></summary>

将已对齐的数据保存为 `pairs.csv`。下面两行是演示数据。  
Save aligned pairs as `pairs.csv`. These two rows are synthetic examples.

```csv
case_id,quantity,unit,role,sample,reference,prediction
A,Force,N,backcalc,1,0,1
A,Force,N,backcalc,2,2,1
```

```matlab
R = check_pairs('pairs.csv','metrics.csv');
disp(R)
```

本例的 Bias 为 0 N，RMSE 为 1 N。按工况、物理量、单位和用途分组，组内采样序号必须唯一。  
Expected bias is 0 N and RMSE is 1 N. Each sample number must be unique within its case, quantity, unit and role.

| role | 用途 / Meaning |
| --- | --- |
| `backcalc` | 同源回代 / Back-calculation |
| `calibration` | 参数标定 / Calibration |
| `holdout` | 留出工况 / Held-out prediction |
| `experiment` | 独立实验 / Independent experiment |

</details>

> **证据边界 · Evidence limits**  
> `check_pairs` 只计算已有配对数据的误差。重新求解需要实际方程、参数及载荷历程。同源回代只能检查一致性。  
> `check_pairs` compares supplied values. Recomputing a response requires the model equations, parameters and loading history. Back-calculation alone establishes consistency, not independent experimental validation.

## 项目文件 · Resources

[工作流 / Workflow](sci-simulation-paper/SKILL.md) · [数据规范 / Data guide](sci-simulation-paper/references/data.md) · [图表规范 / Figure guide](sci-simulation-paper/references/design.md) · [误差脚本 / Metrics](sci-simulation-paper/scripts/check_pairs.m) · [MIT License](LICENSE)

投稿前请复核原始数据、引用、图像使用权限和期刊披露要求。  
Before submission, verify the data, citations, image permissions and journal disclosure requirements.
