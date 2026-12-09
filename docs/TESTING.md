# Testing

Tests must distinguish physical-board validation from host or QEMU substitutes.

## Character-Device Smoke Test

- Confirm module loading and `/dev/aesdchar` existence.
- Write known bytes and read them back according to the implemented device API.
- Capture kernel logs and exact results.

## TCP Smoke Test

- Start the server.
- Connect one client and send a known protocol message.
- Verify the response.
- Confirm received data reaches the character-device path where hardware permits.

## Integration Evidence

Record board/interface/IP, revisions, commands, serial logs, client output and server logs.

## Defer for Scope

Concurrency stress, wraparound stress and failure injection may be deferred if they exceed six-hour sprint capacity. Mark such work as future work rather than completed validation.
