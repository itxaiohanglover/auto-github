# Review Reply Templates

默认要求：
- 感谢反馈
- 逐点回应
- 只承诺真实已做的改动
- 语气自然、简洁、协作
- 不自动发布

---

## 模板 1：已修复并更新

Thanks for the review — addressed the following points:

- {已修复点 1}
- {已修复点 2}

I've updated the PR accordingly. Please take another look when you have a chance.

---

## 模板 2：部分修复 + 待确认

Thanks for the review!

### Addressed
- {已处理点 1}
- {已处理点 2}

### Still open
- {待确认点}: {当前判断或疑问}

I've updated the PR for the addressed items. For the remaining point, I'd like to confirm the expected direction before expanding the change.

---

## 模板 3：请求指导

Thanks for the feedback.

I'm not fully sure about the expected direction for:
- {问题点 1}
- {问题点 2}

Could you clarify how you'd prefer this to be handled? I want to make sure the next revision matches your expectation.

---

## 模板 4：极简确认

Thanks for the review! I've addressed the feedback and updated the PR. Please take another look when you have a chance.

---

## 特殊场景

### Feedback 不清晰
Thanks for the review. Could you clarify what you'd like to see changed in {具体位置或点}? I want to make sure I address it correctly.

### 超出当前 PR 范围
Thanks for the feedback. The point about {部分} makes sense, but it would expand this PR beyond the current issue scope. Would you prefer a follow-up PR for that, or should I extend this one?

### CI 失败
Thanks for flagging this. I've addressed the CI failure caused by {原因}, and the relevant checks now pass locally / in the updated run.

### 方案分歧
Thanks for the suggestion. I took the current approach because {原因}. My main concern with the broader alternative is {原因}. That said, I'm happy to adjust if you'd prefer that direction.

### maintainer 要求扩大范围
Understood — I can expand the scope to cover {范围}. I'll update the plan and keep the changes as reviewable as possible.

---

## 使用规则

- 先检查仓库是否有自己的 review 回复习惯或规范
- 优先逐点回应，不要笼统说"已处理"
- 不要争论非核心点
- 不要承诺没做的事
- 不要过度道歉或过度感谢
