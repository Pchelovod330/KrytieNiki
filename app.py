import sys
from pathlib import Path

import webview

# внутри exe PyInstaller распаковывает файлы во временную папку _MEIPASS
BASE = Path(getattr(sys, "_MEIPASS", Path(__file__).parent))

webview.create_window("krytieNiki", str(BASE / "index.html"), width=920, height=760, min_size=(380, 500))
webview.start()
