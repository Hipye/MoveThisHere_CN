# 反编译参考资料（不参与编译）

## 内容

| 文件 | 说明 |
|---|---|
| `MoveThisHere.decompiled.cs` | 原 Steam mod `2667816955`（Move This Here v1.7）的反编译 C# 源码 |
| `MoveThisHere.il` | 原 mod 的 IL 反汇编 |

## 来源

- 来源：Steam Workshop `2667816955`，Move This Here v1.7，`staticID = MoveThisHere`
- 反编译工具：`ilspycmd 11.3.0`（`D:\AndroidStudio\.dotnet-tools\ilspycmd.cmd`）
- 原始产物存放位置：`D:\tmp\opencode\`

## 用途

仅供汉化/功能改造时对照原逻辑（文本键、`HaulingPoint` 行为、UI 结构等）查阅。
本目录的 `.cs` 已在 `MoveThisHere_CN.csproj` 中通过 `<Compile Remove="reference\**\*.cs" />`
排除，不会参与编译，也不会被 `DeployMod` 复制进游戏 mod 目录。

## 汉化工程说明

汉化与新增功能（固定克数按钮）的实现位于项目根目录 `MoveThisHere_CN.cs`，
工程与产物名均为 `MoveThisHere_CN`（staticID 不同，避免与原 mod 冲突，可同时启用）。
