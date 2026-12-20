# k-cache-expiring

K0682 · 定时过期缓存 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数键的 TTL 缓存，最多 128 项，外部提供单调时间。到期边界即失效，拒绝逆向时间和溢出。

## 架构与安装

公开接口与实现位于 [`cache_expiring.k`](cache_expiring.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_expiring;`：

```sh
k add kense-labs/k-cache-expiring --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_expiring.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：1 至 8 的 TTL 与 0 至 9 的访问时间组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
