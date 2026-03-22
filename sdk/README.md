# Volcengine Object Storage(TOS) C SDK

## Local Dependency Build
This workspace supports building the SDK and demo with dependencies stored entirely inside the repository, without installing them into system locations.

Local dependency layout:

- `third_party/debs`: downloaded `.deb` packages
- `third_party/pkgroot/usr`: extracted local headers and libraries
- `scripts/build_tos_demo.sh`: build script for the SDK and demo
- `scripts/run_tos_demo.sh`: run script for the demo

Integrated local dependencies:

- `libcurl`
- `apr`
- `apr-util`
- `cJSON`
- `mxml`

## Build
Run from the repository root:

```bash
bash scripts/build_tos_demo.sh
```

Build outputs:

- `build-sdk-demo/build/Release/lib/libve_tos_c_sdk.so`
- `build-sdk-demo/build/Release/lib/libve_tos_c_sdk_static.a`
- `build-sdk-demo/build/Release/bin/object_base`

## Run Demo
The demo reads configuration from environment variables:

```bash
export TOS_ENDPOINT=your-endpoint
export TOS_REGION=your-region
export TOS_BUCKET=your-bucket
export TOS_MULTIPART_OBJECT=your-object-key
export TOS_SECRET_ID=your-access-key-id
export TOS_SECRET_KEY=your-access-key-secret

# optional
export TOS_STS_TOKEN=your-sts-token
export TOS_FILE_PATH=/absolute/path/to/local/file

bash scripts/run_tos_demo.sh
```

Notes:

- If `TOS_FILE_PATH` is not set, the file multipart upload test is skipped.
- The current CMake setup resolves direct SDK dependencies from `third_party/pkgroot/usr`.
- Some transitive runtime dependencies of `libcurl`, such as `libssl` and `libz`, may still come from the system runtime.
