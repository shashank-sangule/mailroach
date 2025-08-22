FROM rust:latest

WORKDIR /app

RUN apt-get update && apt install lld clang -y

COPY . .

RUN cargo build --release

ENTRYPOINT [ "./target/release/zero2prod" ]