# Wedding Conductor

An event-based music playback orchestration system designed for private events like weddings and parties. The system enables a designated Conductor to manage playback while allowing Guests to influence the music experience through structured interaction.

## Overview

Wedding Conductor is built around three core principles:
- **Authority**: The Backend is the source of truth, managing all event state and queue logic
- **Determinism**: Playback decisions are consistent and recoverable
- **Recoverability**: The system handles disconnections and failures gracefully

This repository contains the **Conductor Client** - a native desktop application that serves as the control interface for event operators.

## Current Status

🚧 **Early Prototype Phase** - Building the Conductor client foundation

**Completed:**
- Project scaffolding with Odin + Raylib
- Cross-platform build system (Linux + Windows)
- Timestamp-based build versioning with history
- OLS (Odin Language Server) integration

**In Progress:**
- Core data structures (Event, Queue, Track, PlaybackState)
- UI/UX design and implementation

**Future:**
- Backend integration (WebSocket communication)
- Guest client application
- Music provider integrations (Spotify, Apple Music, etc.)
- Advanced queue management and rules

## Technology Stack

- **Language**: [Odin](https://odin-lang.org/) - Fast, concise, readable systems programming
- **Graphics**: [Raylib](https://www.raylib.com/) - Simple and easy-to-use game/UI library
- **Platform**: Cross-platform (Linux, Windows, with macOS support planned)

## Building

### Prerequisites
- Odin compiler ([installation guide](https://odin-lang.org/docs/install/))
- Raylib (included with Odin's vendor libraries)

### Build Commands

```bash
# Build for Linux (rapid testing)
./build.sh

# Build for Windows
./build.sh windows

# Build for both platforms
./build.sh both

# Run the latest build
./run.sh
```

Builds are automatically timestamped (e.g., `conductor_20251216_220530`) and previous builds are archived to `bin/hist/` on successful compilation.

## Project Structure

```
wedding_conductor/
├── src/
│   └── main.odin           # Main application entry point
├── bin/                    # Build output directory
│   └── hist/              # Historical builds archive
├── build.sh               # Cross-platform build script
├── run.sh                 # Run latest build helper
├── ols.json              # Odin Language Server config
├── SystemDesign.txt      # Detailed architecture document
└── README.md
```

## Architecture

The Wedding Conductor system consists of three main components:

1. **Conductor Client** (this repository)
   - Native desktop application
   - Event control (Create/Start/End/Pause)
   - Playback management (Play/Pause/Skip/Override)
   - Queue visualization and manipulation
   - Connection status monitoring

2. **Backend Orchestration Service** (planned)
   - Event lifecycle management
   - Authoritative queue and state management
   - Rule enforcement
   - WebSocket communication hub

3. **Guest Client** (planned)
   - Mobile-friendly web interface
   - QR-code based joining
   - Song requests and voting
   - Real-time event participation

See [SystemDesign.txt](SystemDesign.txt) for detailed architectural documentation.

## Development Phases

### Phase 1: Core Infrastructure (Current)
- ✓ Conductor client shell
- ✓ Build system
- ⏳ Core data structures
- ⏳ Basic UI implementation
- ⏳ Manual queue control

### Phase 2: Stability and Reconciliation
- Heartbeat protocol
- Drift detection
- Recovery logic
- WebSocket communication

### Phase 3: Guest Influence Layer
- Read-only guest state
- Request intake
- Voting logic

### Phase 4: Provider Integrations
- Playback execution abstraction
- Spotify/Apple Music adapters

## Contributing

This is currently a personal project in early development. Contributions, suggestions, and feedback are welcome once the core foundation is established.

## License

TBD

## Contact

Created by [@TBick](https://github.com/TBick)

---

*Built with [Odin](https://odin-lang.org/) and [Raylib](https://www.raylib.com/)*
