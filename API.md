# 可扩展数据表示接口草案

建议导入名为 `codec_edn`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_form(src: const u8[:], out: EdnStats&) -> i64
is_valid_edn(src: const u8[:]) -> bool
encode_keyword(name: const u8[:], out: u8[>..]&) -> bool
encode_string(s: const u8[:], out: u8[>..]&)
encode_int(val: i64, out: u8[>..]&)
edn_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 模式与二进制片段，首个夹具使用「为可扩展数据表示构造最小有效模式与二进制片段，调用 parse_form。对照组覆盖空记录、未知字段和多字节整数」 |
| 成功 | 返回类型值与偏移，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。截断输入不得越界读取 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
