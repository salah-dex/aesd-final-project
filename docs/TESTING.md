# Testing Plan

Record each test command, environment, expected result and observed result. Distinguish physical-board tests from host/QEMU tests.

## Driver Smoke Test

- Confirm the module loads and `/dev/aesdchar` exists.
- Write a short known byte sequence, read it back according to the driver's interface, and compare exact bytes.
- Record permissions, kernel logs and any cleanup needed.

## TCP Smoke Test

- Start the server and connect using a documented client command/script.
- Send one known message using the protocol's expected terminator/boundary.
- Verify the server's response and, where possible, inspect the character-device data.
- Disconnect and confirm the server remains usable.

## Minimal Integration Test

Verify the same known input travels from a remote client through the TCP server into `/dev/aesdchar` and the expected response returns. Record the board, interface/IP, software revisions and logs.

## Evidence and Limitations

Capture serial/kernel logs and client/server output for physical tests. Mark tests run under QEMU or on the host as substitutes, not physical hardware evidence. Defer concurrency, wraparound stress and failure-injection tests if they exceed the 18-hour project capacity; list them as future work instead of claiming coverage.
