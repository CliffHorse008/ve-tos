# ve-tos

本仓库提供火山云 TOS C SDK 的本地依赖构建方案，依赖包直接保存在工作区内，不安装到系统目录。

## 目录说明

- `sdk`
  SDK 源码与原始 README
- `third_party/debs`
  下载的 `.deb` 依赖包
- `third_party/pkgroot/usr`
  解包后的本地头文件和库
- `scripts/build_tos_demo.sh`
  从仓库根目录构建 SDK 和 demo
- `scripts/run_tos_demo.sh`
  从仓库根目录运行 demo

## 本地依赖

当前本地集成的直接依赖包括：

- `libcurl`
- `apr`
- `apr-util`
- `cJSON`
- `mxml`

这些依赖从 `third_party/pkgroot/usr` 查找，不需要执行系统级安装。

## 构建

在仓库根目录执行：

```bash
bash scripts/build_tos_demo.sh
```

也可以直接使用根目录 CMake 入口：

```bash
cmake -S . -B build-sdk-demo -DCMAKE_BUILD_TYPE=Release -DBUILD_TEST_DEMO=ON
cmake --build build-sdk-demo -j"$(nproc)"
```

构建产物：

- `build-sdk-demo/build/Release/lib/libve_tos_c_sdk.so`
- `build-sdk-demo/build/Release/lib/libve_tos_c_sdk_static.a`
- `build-sdk-demo/build/Release/bin/object_base`

## 运行 demo

```bash
export TOS_ENDPOINT=your-endpoint
export TOS_REGION=your-region
export TOS_BUCKET=your-bucket
export TOS_MULTIPART_OBJECT=your-object-key
export TOS_SECRET_ID=your-access-key-id
export TOS_SECRET_KEY=your-access-key-secret

# 可选
export TOS_STS_TOKEN=your-sts-token
export TOS_FILE_PATH=/absolute/path/to/local/file

bash scripts/run_tos_demo.sh
```

说明：

- 未设置 `TOS_FILE_PATH` 时，文件分片上传测试会跳过
- 当前 CMake 会从 `third_party/pkgroot/usr` 解析 SDK 的直接依赖
- `libcurl` 的部分系统级转依赖仍可能由系统运行时提供

## 详细说明

更详细的 SDK 说明见：

- [sdk/README-zh.md](/home/xuanma/code/ve-tos/sdk/README-zh.md)
- [sdk/README.md](/home/xuanma/code/ve-tos/sdk/README.md)
