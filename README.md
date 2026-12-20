# k-office-ods

K1384 · 开放表格格式 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OpenDocument 电子表格（ODS）工作表维度与空单元解析器，校验行列数上限与非空单元格统计。

## 架构与安装

根门面 [`office_ods.k`](office_ods.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_ods;`：

```sh
k add kense-labs/k-office-ods --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_ods.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：工作表行数、列数、非空单元数与不支持宏标记共 48 组 ODS 工作表验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
