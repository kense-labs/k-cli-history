# 有限域契约验证

- 实现提交 `9974873804d9315719a9be57a45b6a9faeeae308`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界命令历史管理器，支持连续重复抑制、空白命令拒绝与满容量 FIFO 淘汰，确保历史表容量严格受限。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 15 个，为假的有 9 个。
- 输入边界为容量 0..3、历史长度 0..3 与新命令（空/重复/新项）共 48 组写入验证。
- 契约文件 SHA-256 为 `a3ca893cee547487c11398e45dc89c05b26c983296db7e0da805469b5cca4817`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if h.count > 0 && h.entries[h.count - 1][..] == cmd {` 改为 `    if h.count > 1 && h.entries[h.count - 1][..] == cmd {` 后，第 9 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
