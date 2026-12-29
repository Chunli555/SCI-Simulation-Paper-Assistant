# 综述、证据矩阵与图

## 40 篇综述

记录检索日期、数据库、同义词组合、纳排标准和去重结果。按材料或系统、机制、尺度、方法和验证路径交叉检索，追溯经典研究并更新近期同行工作。用 DOI 和规范标题去重，核对作者、年份、出处、勘误与撤稿状态。优先原始论文。元数据可确认书目，机制和验证标记要回到相应原文。逐篇记录 evidence.csv 的 citation_key、DOI 或持久链接、原文页/节/图、支持的论点、局限和矩阵编码依据。无法核实的列为候选，不补造到 40 篇。

按争议和证据组织段落，写清哪些结论一致、哪些因边界或测量定义不同而不可比、哪项对照可以区分解释。正文覆盖 40 篇并与文献库双向核对。综述末尾接 Table 1，然后由矩阵推导研究问题。不要用文献空白单独证明首创。

## Table 1

参照 assets/table.png。复制 assets/matrix.csv 到项目，按文献填充。采用可编辑三线表，顶部 Study、Year、Material or system 跨两行，Evidence、Mechanisms、Scale and checks 分组下设短码，组下局部横线。年份升序，同年作者消歧。Present study 单独加粗置底并加分隔线。40 篇过长时续页重复表头，若期刊限页主文精选并说明标准，补充表保留全量。

橡胶项目可自定义 AG 热老化测量、CY 循环试验、MI 微观观测、SF 软化、TD 时间依赖、ID 界面损伤、RC 再接触、MS 多尺度传递、EN 能量核算、RV 代表体积检查、IV 独立验证。这是建议字典，截图底注不完整。其他课题重设列。证据列 ■ 有、□ 明确无，机制和检查列 ● 完整、◐ 部分、○ 明确无，? 信息不足，— 不适用。预先定义完整和部分的判据，脚注解释全部代码、二手数据和符号。逐格可追溯，本文同标准。检查 PDF 字体与换行。

## MATLAB 环形图

参照 assets/ring.png。示例调用仅演示排版，按实证内容替换，竖线换行。由正上方起顺时针一一配对内圈假设与外圈检验。

```matlab
ring_chart('Fig1',"MULTISCALE CYCLIC RESPONSE","Interface to specimen","Load|protocol", ...
 ["NETWORK","CELL","SPECIMEN"], ...
 ["Age label","Single rate","Perfect|bond","Open crack","Cell stress","Uniform|modulus","Fixed peak","One strain"], ...
 ["Age holdout","Rate sweep","Bond loss","Contact|test","Energy|transfer","Field map","Peak order","Amplitude|sweep"])
```

默认三段外弧、八组红绿节点、中央拉伸试件和底部图例。实际数量不同则改项目脚本中的角度、半径、节点数与断言，不凑条目。非拉伸研究替换中央几何与箭头。导出矢量 PDF 和 300 dpi PNG，按目标刊要求调整，检查双栏缩放、裁切和重叠。

## 云图

从真实求解器结果导出，保留场变量、分量、坐标系、截面、时刻、步号、单位、变形倍率和节点平均规则。对照组固定视角、范围、色标和掩膜。顺序量用感知均匀色图，有符号差值用零中心发散色图，标明截断和超界值。正文给极值位置、区域统计或剖面曲线，说明奇异点处理。无场文件时列出所需导出项，禁止用示意图代替结果。
