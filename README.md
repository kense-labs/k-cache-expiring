# k-cache-expiring

K 语言的定时过期缓存库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数键的 TTL 缓存，最多 128 项，外部提供单调时间。到期边界即失效，拒绝逆向时间和溢出。

## 使用

```k
import cache_expiring from "kense-labs/k-cache-expiring@main";
```

[实际接口](cache_expiring.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为1 至 8 的 TTL 与 0 至 9 的访问时间组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
