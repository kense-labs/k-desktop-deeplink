# 有限域契约验证

- 实现提交 `e005bcd54791bba8cb37f8a4d75c6eb5e6f2c72f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为桌面自定义协议深链接路由器，校验 `kense://` 协议前缀并解析目标动作路径，拒绝非法协议或空路由。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 9 个，为假的有 15 个。
- 输入边界为多种合法/非法深链接 URL 样本共 32 组路由分发验证。
- 契约文件 SHA-256 为 `8959872c07c75ad439f3a1f601b8322c50b6ac80150c2fee5c0927d63f926166`。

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

在临时副本把 `    if rest == "settings" { return RouteResult { ok: true, rc: 0, route_id: 2, path_len: rest.len }; }` 改为 `    if rest == "settings" { return RouteResult { ok: true, rc: 0, route_id: 9, path_len: rest.len }; }` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
