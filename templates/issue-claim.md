# Issue Claim Comment Templates

默认要求：
- 自然
- 简洁
- 不夸大
- 不承诺时间
- 不自动发布
- 先体现你理解了问题，再表达认领意图

---

## 模板 1：直接认领版

Hi, I'd like to work on this issue.

From a first pass, it looks like this may involve:
- {相关模块或文件}
- {相关测试或行为}

My plan is to first inspect the current implementation and tests, then make the smallest valid fix and update the nearest relevant tests.

If this direction sounds right, I can start with a draft PR.

---

## 模板 2：认领 + 确认方向版

Hi, I'd like to work on this issue.

From a first pass, it looks like this may involve:
- {模块/文件 1}
- {模块/文件 2}

My plan is to keep the change scoped and start from the nearest existing tests before proposing a fix.

One quick question: {需要确认的问题}

If this direction matches your expectations, I can start with a draft PR.

---

## 模板 3：轻量跟进版

Hi, I'm looking into this issue.

I'll first inspect the relevant implementation and tests to confirm the smallest valid fix path. If it looks like a good fit, I can follow up with a draft PR.

---

## 可选补充句

仅在确实相关时使用：

- I previously worked on a related area in #{PR号}, so I can continue from there if helpful.
- I'll keep the change scoped to this issue and avoid unrelated refactoring.
- I'll start from the nearest existing tests rather than introducing broader changes.

---

## 使用规则

- issue 清晰、边界明确：优先使用"直接认领版"
- issue 略模糊、需要对齐方向：使用"认领 + 确认方向版"
- 还没完全判断要不要接：使用"轻量跟进版"

---

## 不要写的内容

- 不要承诺具体时间
- 不要长篇介绍自己的背景
- 不要过度技术展开
- 不要空泛表达热情
- 不要夸大你已经完成的分析
