# Ego Campus Copilot

一个面向 **香港城市大学（东莞）** 学生的 Codex Skill：用 **ego lite** 把 **Outlook、SIS、Canvas** 串起来，减少找课程、翻通知、查考试和整理待办时的重复操作。

> 默认只读。不会代你注册课程、提交作业、发送邮件或修改邮箱状态。

## 它能做什么

| 场景 | 主要来源 | 典型结果 |
|---|---|---|
| 找本学期课程 | Canvas | 课程名称、直接链接、可用栏目 |
| 查近期邮件 | Outlook | 按截止日期排序的待办、重要通知、已过期事项 |
| 查个人考试 | SIS | 日期、开始时间、课程、考场、冲突 |
| 汇总作业 | Canvas + Outlook | 官方通知与课程交件时间分开核对 |
| 下载课程附件 | Canvas / Outlook | 保持登录态读取原始文件 |

关键原则不是“永远从某个网站开始”，而是先判断 **哪一个是权威来源**：

```mermaid
flowchart LR
    Q[校园任务] --> S{需要什么信息?}
    S -->|个人考试/选课| SIS
    S -->|官方通知/截止日| Outlook
    S -->|课程/作业/材料| Canvas
    SIS --> R[核对并输出行动清单]
    Outlook --> R
    Canvas --> R
```

## 前置条件

- Codex 桌面版
- ego lite 已安装，且 `ego-browser` 命令可用
- 已在 ego lite 中登录学校 Outlook / Portal

这个 Skill 不包含、也不会要求把密码写进仓库。

## 安装

### Windows

克隆仓库后，在 PowerShell 中运行：

```powershell
git clone https://github.com/ywh555hhh/ego-campus-copilot.git
Set-Location ego-campus-copilot
.\scripts\install.ps1
```

若安装目录已存在，脚本会停止而不是覆盖。

### 手动安装

把整个 `ego-campus-copilot` 文件夹放到：

```text
%USERPROFILE%\.codex\skills\ego-campus-copilot
```

macOS / Linux 对应：

```text
~/.codex/skills/ego-campus-copilot
```

重新打开 Codex 或刷新 Skills 列表后，使用：

```text
$ego-campus-copilot
```

## 示例

```text
Use $ego-campus-copilot to find my current Canvas courses and give me a course map.
```

```text
Use $ego-campus-copilot to review my school Outlook mail for the last 30 days and produce a prioritized todo list.
```

```text
Use $ego-campus-copilot to check my SIS exam timetable for Semester A 2026/27.
```

## 仓库结构

```text
ego-campus-copilot/
├─ SKILL.md
├─ agents/openai.yaml
├─ references/
│  ├─ outlook.md
│  ├─ sis.md
│  ├─ canvas.md
│  └─ workflows.md
└─ scripts/install.ps1
```

`SKILL.md` 只保留通用判断和路由。具体门户操作按需读取对应 reference，避免每次把所有平台说明塞进上下文。

## 隐私与边界

- 不保存密码、Cookie、令牌、学号、个人邮箱或一次性验证码。
- 登录、SSO、CAPTCHA、2FA 或设备确认一律交给用户完成。
- 个人信息、未脱敏截图和教师课程材料不应提交到公开仓库。
- 发送邮件、提交作业、选课/退课、删除或归档邮件属于外部写入，必须单独获得明确授权。
- 学校页面和门户路径可能更新；失败时先重新读取 `ego-browser skill` 和当前页面快照，不要猜测页面结构。

## 适配其他学校

门户 URL、按钮名称和认证流程可见于 `references/`。复制本仓库后修改这些位置即可复用整体方法；默认只读、权威来源分层、人工处理认证的边界应保留。

## 致谢

工作流基于 Codex Skill 机制与 ego lite 的持久浏览器会话能力整理。不是学校官方产品。
