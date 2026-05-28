FROM alpine:latest

RUN apk add --no-cache ca-certificates

# Download the latest PocketBase binary
RUN wget https://github.com/pocketbase/pocketbase/releases/latest/download/pocketbase_linux_amd64.zip \
    && unzip pocketbase_linux_amd64.zip \
    && rm pocketbase_linux_amd64.zip \
    && chmod +x pocketbase \
    && mv pocketbase /usr/local/bin/pocketbase

EXPOSE 8080

# Use $PORT for Railway compatibility + /pb_data for volume
CMD ["sh", "-c", "pocketbase serve --http=0.0.0.0:$PORT --dir=/pb_data"]
