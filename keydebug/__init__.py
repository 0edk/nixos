from aqt import mw
from aqt.debug_console import show_debug_console
from aqt.qt import QKeySequence, QShortcut

QShortcut(QKeySequence("Ctrl+Alt+D"), mw, activated=show_debug_console)
