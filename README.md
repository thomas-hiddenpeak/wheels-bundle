# Wheels 分卷包说明

这个目录下的脚本会把当前 `wheels/` 目录打成一个 `tar.gz`，再按 95MB 分卷，方便上传到 GitHub。

## 产物

- `bundle/wheels.tar.gz.part-000`
- `bundle/wheels.tar.gz.part-001`
- `bundle/wheels.tar.gz.part-002`
- ...
- `bundle/manifest.txt`

## 打包

在 `wheels/` 目录内执行：

```bash
bash package_wheels.sh
```

默认行为：

- 输入目录：当前 `wheels/` 目录
- 输出目录：`wheels/bundle`
- 分卷大小：95MB

也可以自定义输入/输出目录：

```bash
bash package_wheels.sh /path/to/wheels /path/to/output
```

## 恢复

把所有分卷文件放回同一个目录后，执行：

```bash
bash restore_wheels.sh
```

默认会把内容恢复到 `wheels/restored/`。

也可以自定义输入/输出目录：

```bash
bash restore_wheels.sh /path/to/bundle /path/to/restored
```

## 上传建议

- 把 `bundle/` 里的所有分卷文件上传到 GitHub Release assets。
- 下载后把这些分卷放到同一目录，再运行恢复脚本。
- 如果你想校验完整性，可以在上传前后对 `bundle/` 计算 `sha256sum`。