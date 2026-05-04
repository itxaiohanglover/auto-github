---
name: intake-issue
description: 在认领 issue 前分析其价值、难度、模块、测试路径，并生成认领评论草稿，不自动执行对外动作
context: fork
agent: Explore
---

# Intake Issue Skill

## 触发时机

用户想要认领一个 issue，或请 Claude 分析某个 issue 是否适合认领。

## 目标

1. 分析 issue 的难度、匹配度、涉及模块
2. 判断是否符合仓库的贡献策略
3. 生成认领评论草稿（**不自动发布**）
4. 为后续 fix-issue 做好准备

## 执行流程

### Step 0: 当前目录确认

**目录检查**：
```bash
pwd  # 确认在 auto-github 根目录
# 此 skill 主要分析，不修改真实仓库代码
```

### Step 1: 读取仓库画像

```
读取: profiles/{仓库名}/repo-profile.md
读取: profiles/{仓库名}/contribution-strategy.md
读取: profiles/{仓库名}/narrative.md
```

**关键信息提取**：
- 仓库技术栈（优先 TS/Python）
- 应该避免的领域
- 应该优先的领域
- Maintainer 偏好

### Step 2: 分析 issue

**基础信息**：
- Issue 标题、编号、标签
- Issue 类型（bug / feature / enhancement / docs）
- 优先级

**技术分析**：
- 涉及哪些模块？
- 需要什么技术栈？
- 难度评估（1-5 分）
- 测试位置在哪里？

**工程影响力分析**：
- 能体现什么工程价值？
- 是否符合叙事定位？

**风险评估**：
- 是否在避免列表？
- 是否有 ongoing 的相关 PR？
- 是否需要 maintainer pre-approval？

### Step 3: 生成认领决策

**推荐认领**（满足以下条件）：
- ✅ 难度 2-4 分
- ✅ 技术栈匹配（优先 TS/Python）
- ✅ 符合贡献策略
- ✅ 能体现工程影响力
- ✅ 测试路径清晰

**不推荐认领**（任一条件）：
- ❌ 难度 1 分（太简单）
- ❌ 难度 5 分（太复杂）
- ❌ 在避免列表
- ❌ 技术栈不匹配
- ❌ 测试路径不清晰

**需要更多信息**（任一条件）：
- ⚠️ Issue 描述不清楚
- ⚠️ 无法确定涉及模块
- ⚠️ 无法定位测试路径
- ⚠️ 需要先和 maintainer 对齐方向

### Step 4: 生成输出

#### 输出格式：Issue 分析报告

```markdown
## Issue 分析报告

### 基础信息
- **Issue**: #{编号} - {标题}
- **类型**: {Bug/Feature/...}
- **优先级**: {高/中/低}
- **仓库**: {仓库名}

### 技术分析
- **涉及模块**: {模块列表}
- **技术栈**: {TS/Python/Java/...}
- **难度**: {X}/5
- **测试位置**: {测试文件路径}

### 工程影响力
- ✅ {工程价值点 1}
- ✅ {工程价值点 2}

### 风险评估
- ✅/⚠️/❌ {风险点}

### 结论
✅/❌ 推荐认领
{理由}
```

#### 输出格式：认领评论草稿（英文）

```markdown
Hi @maintainer, I'd like to work on this issue.

## My Approach

Based on the issue description, I plan to:

1. **Investigate**: {调查计划}
2. **Fix**: {修复方案}
3. **Test**: {测试策略}

## Questions

- {问题 1}
- {问题 2}

Looking forward to working on this!
```

### Step 5: 用户确认

**重要**：不自动发布评论。

```
✅ Issue 分析完成

[分析报告]

[认领评论草稿]

**下一步**：
1. 审查分析报告
2. 如果同意，手动复制评论草稿到 issue 页面发布
3. 如果认领成功，使用 fix-issue skill 开始修复

是否需要我调整评论草稿的语气或内容？
```

## 约束与规则

1. **不自动发布评论**
2. **优先 TS/Python**：同等条件下优先推荐
3. **工程影响力导向**：优先推荐能体现工程质量的 issue
4. **尊重画像策略**：严格遵循避免列表
5. **测试路径清晰**：无法确定测试位置时不推荐认领
6. **避免具体假设**：不假设特定语言、框架、时间线

## 后续 skill 调用

用户确认认领成功后，下一步使用 `fix-issue`：
- 定位代码
- 设计最小改动方案
- 修改实现与测试
- 生成 Draft PR 草稿
