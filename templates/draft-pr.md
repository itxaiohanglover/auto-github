# Draft PR Templates

默认要求：
- 问题清楚
- 方案简洁
- 验证真实
- 风险诚实
- 不夸大
- 不承诺时间

---

## ⚠️ 仓库模板优先级

**使用前必须检查**：
- `.github/pull_request_template.md`
- `.github/PULL_REQUEST_TEMPLATE.md`
- 仓库根目录或 `docs/` 下的 PR template
- `CONTRIBUTING.md` 中的 PR 格式要求
- maintainer 在旧 PR 中的格式习惯

**如果仓库有官方 PR 模板**：
- ✅ 优先遵循仓库的格式和字段要求
- ✅ 将下面的内容映射到仓库要求的字段中
- ❌ 不得覆盖或忽略仓库要求的章节

**如果仓库没有模板**：
- 使用下面的模板作为格式参考

**本地模板的定位**：
- 是"内容生成器"，不是"最终格式"
- 帮助产出：问题描述、方案摘要、测试说明、风险说明
- 然后映射填充到仓库模板里

---

## 模板 1：默认版

## {PR title}

### Problem
{1-2 句话描述问题}

### Solution
{1-3 句话描述修复方案，强调最小改动}

### Changes
- **{file_path}**: {what changed}
- **{file_path}**: {what changed}

### Testing
- [x] {新增或更新的测试}
- [x] {现有测试验证}
- [x] {其他验证方式，如有}

### Risk / Notes
- **Risk**: {Low/Medium/High} - {简述}
- {其他必要说明}

{Only use `Fixes #...` if this PR fully resolves the issue}

---

## 模板 2：扩展版

## {PR title}

### Problem
{问题描述}

### Root Cause
{可选，仅在确实需要时写}

### Solution
{方案描述}

### Changes
- **{file_path}**: {change}
- **{file_path}**: {change}
- **{file_path}**: {change}

### Testing
- [x] {测试 1}
- [x] {测试 2}
- [x] {测试 3}

### Risk
- **Risk**: {Low/Medium/High}
- **Scope**: {影响范围}
- **Compatibility**: {兼容性说明}

### Notes
{仅在需要时补充}

---

## 模板 3：极简版

## {PR title}

### Problem
{一句话}

### Solution
{一句话}

### Testing
{一句话}

---

## 使用规则

- 大多数情况用默认版
- 涉及多个模块或需要解释根因时用扩展版
- 文档、小修、配置调整用极简版
- 标题风格遵循仓库惯例
- 仅在完整解决 issue 时使用 `Fixes #...`
- 不要夸大改动，不要写无关背景
