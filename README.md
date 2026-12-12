# k-ffi-cstr

K1022 · 空终止字符串转换 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

同步借用以单个 NUL 结尾的字节切片，最多 65536 字节，含终止符。空切片表示缺少缓冲区。复制时拒绝内部 NUL，成功后明确添加终止符。回调仅返回整数，库不留存借用。无 C 代码、裸指针、字符集转换或宿主 ABI 测试。

## 使用与验证

在消费项目运行 `k add kense-labs/k-ffi-cstr` 和 `k lock`，然后在源码中使用 `import ffi_cstr;`。

[实现](ffi_cstr.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

穷举长度 0 至 8 的全部 511 个零与非零字节排列，独立位掩码判断是否唯一末尾为零，失败不得调用回调改写输出，同时检查复制操作。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
