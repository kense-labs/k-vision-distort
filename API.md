# 畸变矫正接口草案

建议导入名为 `vision_distort`。以下为讨论用伪签名，未承诺 K ABI。

```text
rectify(input, options) -> Result
distort_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标注图与相机参数，首个夹具使用「为畸变矫正构造最小有效标注图与相机参数，调用 rectify。对照组覆盖缩放前后同一标定图案」 |
| 成功 | 返回特征或几何结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。空图及越界区域需提前处理 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
