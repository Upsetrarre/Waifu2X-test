# Waifu2X-test

An experimental offline-friendly setup for the browser-based **unlimited:waifu2x** project, with Android/Termux helper scripts.

This repository is a curated launcher/download setup, not the original upstream project. The web application and pretrained models are fetched from their original source.

## Credits

- Original project: [nagadomi/nunif — unlimited:waifu2x](https://github.com/nagadomi/nunif/tree/master/waifu2x/unlimited_waifu2x)
- Developer: [nagadomi](https://github.com/nagadomi)
- Upstream project license: MIT; see [LICENSE](LICENSE).
- Pretrained ONNX models: [official nunif releases](https://github.com/nagadomi/nunif/releases).

Please retain upstream copyright and license notices when redistributing upstream files. Third-party components and model files may have separate terms; check their respective licenses.

## Android / Termux

```bash
pkg update
pkg install git
git clone https://github.com/Upsetrarre/Waifu2X-test.git
cd Waifu2X-test
bash scripts/setup-termux.sh
bash scripts/download-assets.sh
bash scripts/run.sh
```

Open **http://127.0.0.1:8812/** in your phone browser. Keep Termux open while using the server.

The pretrained model archive is large (hundreds of MB), so it is downloaded separately and is not committed to Git.

## Scripts

- `scripts/setup-termux.sh` — installs Git, curl, unzip, and Python in Termux.
- `scripts/download-assets.sh` — sparse-clones the upstream app directory and downloads the ONNX model archive.
- `scripts/run.sh` — starts a local HTTP server.

## Notes

- Upstream describes this browser app as experimental and requires a modern browser with WebAssembly support.
- Upstream states that image processing occurs in the browser and images are not uploaded to a remote server.
- First setup requires internet access to download the web app and model files. After all dependencies are local, usage can be offline only if the page does not request uncached external resources.
- This is an independent community setup by **Upsetrarre**, not affiliated with or endorsed by nagadomi.

## Upstream references

- [unlimited:waifu2x README](https://github.com/nagadomi/nunif/blob/master/waifu2x/unlimited_waifu2x/README.md)
- [nunif releases and model downloads](https://github.com/nagadomi/nunif/releases)
