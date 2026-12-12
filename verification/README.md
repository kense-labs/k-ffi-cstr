# 有限域契约验证

- 实现提交 `1664d6ca4c3ce6e00de7be9566aee03cce4ada30`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为同步借用以单个 NUL 结尾的字节切片，最多 65536 字节，含终止符。空切片表示缺少缓冲区。复制时拒绝内部 NUL，成功后明确添加终止符。回调仅返回整数，库不留存借用。无 C 代码、裸指针、字符集转换或宿主 ABI 测试。
- [独立判据及枚举](model.k) 生成 511 个观察值，期望为真的有 8 个，为假的有 503 个。
- 输入边界为穷举长度 0 至 8 的全部 511 个零与非零字节排列，独立位掩码判断是否唯一末尾为零，失败不得调用回调改写输出，同时检查复制操作。
- 契约文件 SHA-256 为 `1761700256ee9df46a7d6942edafb715a716d7e745f0682e66b7c89c43f56750`。

## 结果

```text
states: 1021 generated, 511 distinct, 0 left on queue, depth 2
actions (times enabled): Done=510 Evaluate=510
VERDICT: PASS
states: 1023 generated, 512 distinct, 0 left on queue, depth 2
actions (times enabled): Done=511 Evaluate=511
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if contains(data[..data.len - 1], 0)` 改为 `if false` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
