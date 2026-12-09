# Testing

## Test Areas

### Character Device

- Open, read and write operations.
- Circular-buffer wraparound.
- Reads across buffer boundaries.
- Partial reads.
- Concurrent access.

### TCP Server

- Client connection and disconnection.
- Multiple clients.
- Unexpected connection termination.
- Socket and descriptor cleanup.
- Driver access errors.

### Integration

- Remote TCP data reaches `/dev/aesdchar`.
- Data retrieved by the server is returned to the client.
- Server startup follows driver initialization.
- Shutdown leaves the system in a safe state.

## Hardware Evidence

Tests on the board must capture serial-console logs, network validation, module/device node state and representative client/server output.
