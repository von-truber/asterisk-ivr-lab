# Audio Prompts

Audio prompt files (`.ulaw`) are not stored in this repository because
they are binary files that inflate repo size and can be regenerated in
under a minute.

## How to Regenerate

Run the generation script from the repo root:

```bash
sudo bash scripts/generate-sounds.sh
```

This requires `espeak` and `sox` to be installed:

```bash
sudo apt install -y espeak sox libsox-fmt-all
```

## Notes on Cloud Servers

Running `espeak` on a headless cloud VM produces ALSA errors. These are
harmless — the server has no sound hardware. The `--stdout` flag routes
audio to the pipe rather than a speaker. Verify file creation with
`ls -lh /var/lib/asterisk/sounds/custom/` after running the script.
