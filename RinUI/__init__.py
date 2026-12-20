import os

from PySide2.QtCore import QCoreApplication, Qt
from PySide2.QtGui import QGuiApplication

# HiDPI 支持：在 QApplication 创建前设置缩放属性与策略
# Qt 5 需要显式开启 AA_EnableHighDpiScaling / AA_UseHighDpiPixmaps
if QCoreApplication.instance() is None:
    if hasattr(Qt, "AA_EnableHighDpiScaling"):
        QCoreApplication.setAttribute(Qt.AA_EnableHighDpiScaling, True)
    if hasattr(Qt, "AA_UseHighDpiPixmaps"):
        QCoreApplication.setAttribute(Qt.AA_UseHighDpiPixmaps, True)
    # PassThrough 使用精确的小数缩放因子，避免字体模糊
    if hasattr(Qt, "HighDpiScaleFactorRoundingPolicy"):
        QGuiApplication.setHighDpiScaleFactorRoundingPolicy(
            Qt.HighDpiScaleFactorRoundingPolicy.PassThrough
        )

# Qt Quick Controls 2 默认使用 Default (Basic) 样式，避免宿主环境样式干扰
if not os.environ.get("QT_QUICK_CONTROLS_STYLE"):
    try:
        from PySide2.QtQuickControls2 import QQuickStyle

        QQuickStyle.setStyle("Default")
    except Exception:
        pass

from .core import *

__version__ = "0.5.0"
__author__ = "RinLit"
