FROM henrygd/beszel:latest

# Pastikan direktori data tersedia
RUN mkdir -p /beszel_data

# Expose port default Beszel (PocketBase)
EXPOSE 8090

# Jalankan Beszel Hub dengan bind ke 0.0.0.0
CMD ["/beszel", "serve", "--http=0.0.0.0:8090"]
