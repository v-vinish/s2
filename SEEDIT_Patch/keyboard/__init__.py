"""Stub keyboard module - no-ops."""
def block_key(*a, **k): pass
def unblock_key(*a, **k): pass
def unblock_all(*a, **k): pass
def is_pressed(*a, **k): return False
def add_hotkey(*a, **k): pass
def remove_hotkey(*a, **k): pass
def hook(*a, **k): pass
def unhook(*a, **k): pass
def on_press(*a, **k): pass
def on_release(*a, **k): pass
class KeyboardEvent:
    def __init__(self, *a, **k): pass
