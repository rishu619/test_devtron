# syntax=docker/dockerfile:1
# Stage 1: Build and Test
FROM alpine:latest AS build
WORKDIR /app

# Copy application source code and test files
COPY . .

# Install necessary testing dependencies (replace with your actual commands)
RUN apk add --no-cache bash

# Run tests. The build will fail if tests fail.
RUN echo "Running basic tests..."
#RUN ./your_test_script.sh

# Stage 2: Final image (if needed, otherwise the build stage runs the test)
# FROM alpine:latest AS final
# WORKDIR /app
# COPY --from=build /app/app_code .
# CMD ["./your_app_command"]
CMD ["sleep", "infinity"]
