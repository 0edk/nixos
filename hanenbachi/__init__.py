# original by twenty13quarter on Beeminder Forum
# https://forum.beeminder.com/t/anki-integration/10376

import requests
from anki import hooks
from anki.collection import Collection
from aqt import gui_hooks, mw
from aqt.utils import getText

bee_user = "edk"
bee_auth_token = ""

def ask_token() -> None:
    global bee_auth_token
    cfg = mw.addonManager.getConfig(__name__) or {}
    bee_auth_token = cfg.get("token", "")
    if bee_auth_token:
        return
    s, ok = getText("Beeminder API key?")
    if ok:
        bee_auth_token = s
        cfg["token"] = s
        mw.addonManager.writeConfig(__name__, cfg)

def send_datapoint(goal, value, comment="automated from Anki", requestid=None):
    params = {
        'auth_token': bee_auth_token,
        'value': value,
        'comment': comment
    }
    if requestid is not None:
        params['requestid'] = requestid
    return requests.post(
        f'https://www.beeminder.com/api/v1/users/{bee_user}/goals/{goal}/datapoints.json',
        data = params,
    )

def on_note(self, note, deck_id, _old) -> None:
    result = _old(self, note, deck_id)
    n: int = len(self.card_ids_of_note(note.id))
    text: str = note.fields[note.col.models.sort_idx(note.note_type())]
    send_datapoint("gedanki", n, text + " (auto)", note.id)
    return result

Collection.add_note = hooks.wrap(Collection.add_note, on_note, "around")
gui_hooks.main_window_did_init.append(ask_token)
