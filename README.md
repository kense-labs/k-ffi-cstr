# k-ffi-cstr

K1022 · 空终止字符串转换 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

同步借用以单个 NUL 结尾的字节切片，最多 65536 字节，含终止符。空切片表示缺少缓冲区。复制时拒绝内部 NUL，成功后明确添加终止符。回调仅返回整数，库不留存借用。无 C 代码、裸指针、字符集转换或宿主 ABI 测试。

## 架构与安装

公开接口与实现位于 [`ffi_cstr.k`](ffi_cstr.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_cstr;`：

```sh
k add kense-labs/k-ffi-cstr --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_cstr.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：穷举长度 0 至 8 的全部 511 个零与非零字节排列，独立位掩码判断是否唯一末尾为零，失败不得调用回调改写输出，同时检查复制操作。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
