                        ┌─────────────────────────────────────────┐
                        │         Oracle Cloud (Always Free)       │
                        │                                         │
    ┌──────────┐  SIP   │  ┌──────────────────────────────────┐   │
    │  Zoiper  │◄──────►│  │     Asterisk 20 LTS Server       │   │
    │Softphone │ UDP    │  │   Ubuntu 22.04 (ARM64)            │   │
    │(Your PC) │  5060  │  │                                   │   │
    └──────────┘        │  │  ┌────────────────────────────┐   │   │
                        │  │  │  PJSIP (SIP Channel Driver)│   │   │
    ┌──────────┐  SIP   │  │  │  Extensions: 1001, 1002   │   │   │
    │  Zoiper  │◄──────►│  │  └────────────────────────────┘   │   │
    │Softphone │ RTP    │  │                                   │   │
    │(Phone 2) │ 10000- │  │  ┌────────────────────────────┐   │   │
    └──────────┘  20000 │  │  │   Dialplan (extensions.conf│   │   │
                        │  │  │   IVR Menu — Context: ivr  │   │   │
                        │  │  └────────────────────────────┘   │   │
                        │  │                                   │   │
                        │  │  ┌────────────────────────────┐   │   │
                        │  │  │  Audio Prompts (/var/lib/  │   │   │
                        │  │  │  asterisk/sounds/)         │   │   │
                        │  │  └────────────────────────────┘   │   │
                        │  └──────────────────────────────────┘   │
                        │           Public IP: x.x.x.x            │
                        └─────────────────────────────────────────┘

  Ports to open:
  TCP 22    — SSH (your access)
  UDP 5060  — SIP signalling
  UDP 10000-20000 — RTP (audio streams)
