# Stage 1: Builder stage to fetch the content
FROM alpine:latest AS builder
RUN apk add --no-cache git
RUN git clone https://github.com/lishan008/test.git /tmp/git-clone

# Stage 2: Final Nginx serving stage
FROM nginx:alpine

# Copy ONLY the needed index.html file from the 'builder' stage to the final image
COPY --from=builder /tmp/git-clone/index.html /usr/share/nginx/html/index.html

# The final image does not contain git or the /tmp directory, only Nginx and the index.html
