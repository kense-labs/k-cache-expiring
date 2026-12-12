# 有限域契约验证

- 实现提交 `9718f17a9432ae185f92b6cd63a03343c5646ca2`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为整数键的 TTL 缓存，最多 128 项，外部提供单调时间。到期边界即失效，拒绝逆向时间和溢出。
- [独立判据及枚举](model.k) 生成 80 个观察值，期望为真的有 36 个，为假的有 44 个。
- 输入边界为1 至 8 的 TTL 与 0 至 9 的访问时间组合。
- 契约文件 SHA-256 为 `0506cdf4c6556b327be592d5cc7c6820943e5ef9f8bd3109903bbbf2e8a1644e`。

## 结果

```text
states: 159 generated, 80 distinct, 0 left on queue, depth 2
actions (times enabled): Done=79 Evaluate=79
VERDICT: PASS
states: 161 generated, 81 distinct, 0 left on queue, depth 2
actions (times enabled): Done=80 Evaluate=80
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for i in c.n { if c.items[i].end <= now { continue; } c.items[kept] = c.items[i]; kept += 1; }` 改为 `    for i in c.n { if c.items[i].end < now { continue; } c.items[kept] = c.items[i]; kept += 1; }` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
