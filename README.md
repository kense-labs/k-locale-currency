# k-locale-currency

K1310 · 货币显示 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

ISO 4217 货币小数位与符号定位格式化器，区分 0 位（JPY）与 2 位（USD/CNY/EUR）辅币精度并安全拆解整数与小数部。

## 架构与安装

根门面 [`locale_currency.k`](locale_currency.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_currency;`：

```sh
k add kense-labs/k-locale-currency --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_currency.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：币种代码、最小单位金额与正负号共 36 组货币格式化验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
