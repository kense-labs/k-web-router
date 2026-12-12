# k-web-router

K 语言的方法与路径路由库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按方法和路径分段匹配，冒号参数按顺序捕获，忽略查询串。最多 16 个参数，不做 URL 解码。

## 使用

```k
import web_router from "kense-labs/k-web-router@main";
```

[实际接口](web_router.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为方法、路径前缀、参数为空和额外路径段的组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
