# 有限域契约验证

- 实现提交 `6329c50ab545a58eeb6f7064f78c2b44770b47c5`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按方法和路径分段匹配，冒号参数按顺序捕获，忽略查询串。最多 16 个参数，不做 URL 解码。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 1 个，为假的有 15 个。
- 输入边界为方法、路径前缀、参数为空和额外路径段的组合。
- 契约文件 SHA-256 为 `444c3b7a668e3956a28c3dee8d2a812ee722caa5631473f24db9e036cffb339f`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if method != actual || method.len == 0 || !starts_with(path, "/") || !starts_with(pattern, "/") { return false; }` 改为 `    if method == actual || method.len == 0 || !starts_with(path, "/") || !starts_with(pattern, "/") { return false; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
