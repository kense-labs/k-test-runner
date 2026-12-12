# k-test-runner

K 语言的用例发现执行库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

显式登记 K 测试函数，顺序执行并区分预期失败、意外成功和内部错误。不扫描源码或隔离崩溃。

## 使用

```k
import test_runner from "kense-labs/k-test-runner@main";
```

[实际接口](test_runner.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为两个用例的结果码与预期失败掩码组合。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
