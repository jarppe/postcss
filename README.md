# Small docker image with Bun and postcss

## Usage

Mount your CSS sources to `/app/css` and your desired output directory to `/app/public`.

The `ENTRYPOINT` is `bun`:

```
docker run --rm jarppe/postcss:latest --version
```

The default command is `run postcss:watch` which watches your CSS sources and compiles them when a change is detected. For example, in development you can use this by adding this to your `docker-compose.yml`:

```
  postcss:
    image: jarppe/postcss:latest
    volumes:
      - ./css:/app/css
      - ./public:/app/public
```

Single compilation run can be done with command `run postcss:compile` like this:

```
docker run --rm -v ./css:/app/css -v ./public:/app/public jarppe/postcss:latest run postcss:compile
```

## Details

The image is built using the `debian:13-slim` as a base image and it is provided in `linux/amd64` and `linux/arm64` platforms.

## License

Copyright © 2025 Jarppe Länsiö.

Available under the terms of the Eclipse Public License 2.0, see [LICENSE](./LICENSE)
