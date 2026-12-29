FROM henrygd/beszel:latest

# Expose port default Beszel (PocketBase)
EXPOSE 8090

# Jalankan Beszel Hub dengan bind ke 0.0.0.0
CMD ["/beszel", "serve", "--http=0.0.0.0:8090"]
