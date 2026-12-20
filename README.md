# k-geometry-assembly

K1838 · 装配层级 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CAD 装配层级有向无环图 (DAG) 合成器，校验父子引用无环、汇总装配体总质量与最大层级深度，拒绝循环装配依赖。

## 架构与安装

根门面 [`geometry_assembly.k`](geometry_assembly.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_assembly;`：

```sh
k add kense-labs/k-geometry-assembly --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_assembly.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：树形装配、多根装配与环状父子依赖共 16 组 CAD 装配验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
