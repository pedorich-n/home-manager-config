import "dev/justfile.default"

# Check binary cache coverage for a Home Manager configuration
forecast config *args:
    FLAKE_REF="{{ justfile_directory() }}"
    just _run cache-forecast {{ config }} {{ args }}
