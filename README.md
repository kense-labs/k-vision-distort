# k-vision-distort

K1783 · 畸变矫正 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Brown-Conrady 径向镜头畸变模型与不动点迭代去畸变矫正器，验证迭代收敛残差与畸变系数边界。

## 架构与安装

根门面 [`vision_distort.k`](vision_distort.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vision_distort;`：

```sh
k add kense-labs/k-vision-distort --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vision_distort.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：畸变系数 k1、迭代上限与归一化像面坐标共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
