# Use the official Jellyfin image as base
FROM jellyfin/jellyfin:latest

# Set environment variables for Render
ENV PORT=10000

# Expose the port Render will use
EXPOSE $PORT

# Create directories for persistent storage
RUN mkdir -p /config /cache /media

# Set permissions for Jellyfin
RUN chown -R jellyfin:jellyfin /config /cache /media

# Switch to non-root user
USER jellyfin

# Health check for Render
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
  CMD curl -f http://localhost:$PORT/health || exit 1

# Default command with port configuration
CMD ["/jellyfin/jellyfin", "--http", "${PORT}", "--ffmpeg", "/usr/local/bin/ffmpeg"]
