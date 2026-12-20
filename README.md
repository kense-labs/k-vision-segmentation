# k-vision-segmentation

K1792 · 图像区域分割 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二值图像 4-连通域区域分割标记器（BFS 泛洪），为每个独立连通区域分配编号并统计最大区域面积。

## 架构与安装

根门面 [`vision_segmentation.k`](vision_segmentation.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vision_segmentation;`：

```sh
k add kense-labs/k-vision-segmentation --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vision_segmentation.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：图像宽高与多连通分量布局共 24 组状态，验证各区域像素之和等于总前景数。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
