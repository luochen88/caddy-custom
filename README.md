# Caddy Custom

基于 Caddy 2 官方 Docker 镜像，通过 xcaddy 编译，支持 Linux amd64（x86_64）。

- [AliDNS](https://github.com/caddy-dns/alidns) — 阿里云 DNS API，可用于 ACME DNS-01 验证。
- [Caddy Dynamic DNS](https://github.com/mholt/caddy-dynamicdns) — 自动更新 DNS A/AAAA 记录。

## 镜像

```sh
docker pull ghcr.io/luochen88/caddy-custom:latest
docker run --rm ghcr.io/luochen88/caddy-custom:latest caddy list-modules --skip-standard
```

`latest` 指向最近一次通过检查并发布的镜像。每次发布也提供 `build-<run-id>-<attempt>` 标签。最新构建版本及摘要见 [build-info.md](build-info.md)，可用于固定版本和回退。

## 构建计划

- 每周一北京时间 03:17 自动构建，亦可在 Actions 中手动运行。
- 每次重新拉取上游 Caddy 2 官方镜像，获取插件最新版本并编译。
- 检查插件模块及 HTTP 启动，通过后发布至 GHCR。
- 记录成功构建的版本和镜像摘要，保留审计信息与仓库活动。

运行时使用自己的 Caddyfile、持久化数据以及 DNS API 环境变量。
