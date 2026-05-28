FROM alpine:latest

RUN apk add --no-cache ca-certificates

# Pin a specific version (update this when you want a newer release)
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.22.21/pocketbase_0.22.21_linux_amd64.zip \
    && unzip pocketbase_0.22.21_linux_amd64.zip \
    && rm pocketbase_0.22.21_linux_amd64.zip \
    && chmod +x pocketbase \
    && mv pocketbase /usr/local/bin/pocketbase

EXPOSE 8080

CMD ["sh", "-c", "pocketbase serve --http=0.0.0.0:$PORT --dir=/pb_data"]