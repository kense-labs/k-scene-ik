# k-scene-ik

K1492 · 逆向运动学 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 两段逆向运动学(2-Bone IK)可达性判定与关节伸缩求解器，校验骨骼正长度及目标距离三角不等式。

## 架构与安装

根门面 [`scene_ik.k`](scene_ik.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_ik;`：

```sh
k add kense-labs/k-scene-ik --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_ik.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：骨长(l1,l2)、目标距离与严格/夹紧模式共 24 组 IK 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
