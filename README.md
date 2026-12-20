# k-cli-history

K0812 · 历史命令管理 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界命令历史管理器，支持连续重复抑制、空白命令拒绝与满容量 FIFO 淘汰，确保历史表容量严格受限。

## 架构与安装

根门面 [`cli_history.k`](cli_history.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_history;`：

```sh
k add kense-labs/k-cli-history --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_history.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 0..3、历史长度 0..3 与新命令（空/重复/新项）共 48 组写入验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
