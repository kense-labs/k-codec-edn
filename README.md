# k-codec-edn

K0278 · 可扩展数据表示 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Clojure EDN (Extensible Data Notation) 表达式解析，支持向量 []、映射 {}、列表 ()、关键字 :kw、字符串与整数，校验配对括号。

## 架构与安装

根门面 [`codec_edn.k`](codec_edn.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import codec_edn;`：

```sh
k add kense-labs/k-codec-edn --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](codec_edn.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖向量/映射/列表嵌套、括号错配、未闭合字符串与非法关键字共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
