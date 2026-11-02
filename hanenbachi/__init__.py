# original by twenty13quarter on Beeminder Forum
# https://forum.beeminder.com/t/anki-integration/10376

import requests
from anki import hooks
from anki.collection import Collection
from aqt.utils import getText

bee_user = "edk"
bee_auth_token = ""

def send_datapoint(goal, value, comment="automated from Anki", requestid=None):
    if not bee_auth_token:
        s, ok = getText("Beeminder API key?")
        if ok:
            bee_auth_token = s
        else:
            return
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

def on_note(col, note, *args, **kwargs) -> None:
    n: int = len(col.card_ids_of_note(note.id))
    text: str = note.fields[note.col.models.sort_idx(note.note_type())]
    send_datapoint("gedanki", n, text + " (auto)", note.id)

Collection.add_note = hooks.wrap(Collection.add_note, on_note, "after")
