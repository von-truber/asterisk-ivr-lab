# Asterisk IVR Lab — Auto-Attendant Portfolio Project

A fully functional cloud-hosted Auto-Attendant / IVR system built with
Asterisk 20 LTS on Oracle Cloud Always Free.

## What This Demonstrates

- Cloud infrastructure provisioning on Oracle Cloud (OCI)
- Asterisk 20 LTS compiled and installed from source on Ubuntu 22.04
- PJSIP channel driver configuration for SIP extensions
- IVR/Auto-Attendant dialplan with DTMF call routing
- Dual-layer firewall configuration (OCI Security List + iptables)
- NAT traversal for cloud-hosted VoIP (rtp_symmetric, rewrite_contact)
- Audio prompt generation using espeak and sox on a headless server
- Real-world VoIP troubleshooting (SIP registration, one-way audio, routing)

## System Architecture

Zoiper Softphone ──── SIP/UDP 5060 ────► Asterisk 20 LTS
◄─── RTP/UDP 10000-20000 ── Oracle Cloud (Always Free)
Ubuntu 22.04 | VM.Standard.A2.Flex

## IVR Call Flow

Dial 1000
│
├── Press 1 → Sales (Extension 1001)
├── Press 2 → Technical Support (Extension 1002)
├── Press 0 → Operator message
├── No input → Timeout message → Return to menu
└── Invalid → Invalid message → Return to menu

## Tech Stack

| Component | Detail |
|---|---|
| PBX Engine | Asterisk 20 LTS (compiled from source) |
| OS | Ubuntu 22.04 LTS |
| Cloud | Oracle Cloud Always Free — VM.Standard.A2.Flex |
| SIP Driver | PJSIP |
| Softphone | Zoiper 5 |

## Repository Structure

config/          Asterisk configuration files (passwords sanitised)
docs/            Architecture diagram and testing log
scripts/         generate-sounds.sh — regenerates audio prompts
sounds/          README only — audio files are generated locally


## Setup Guide

See the full Project Development Roadmap in `docs/` or follow the
phase-by-phase instructions in the project wiki.

## Expansion Roadmap

- v1.1 — Time-of-day routing (business hours vs after hours)
- v1.2 — Voicemail integration
- v1.3 — CDR logging to MySQL
- v2.0 — Live SIP trunk with real phone number

## Author

Michael Osborne | Technical Support Engineer | Accra, Ghana
GitHub: [von-truber](https://github.com/von-truber)
