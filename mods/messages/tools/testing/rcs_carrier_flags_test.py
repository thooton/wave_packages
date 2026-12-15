#!/usr/bin/env python3
"""Check the actual carrier flag query against a synthetic Phenotype v23 database."""
import json
from pathlib import Path
import re
import sqlite3

root = Path(__file__).resolve().parents[2]
source = root / 'apps/BMms/java/com/android/mms/wave/WaveRcsCarrierFlags.java'
expr = re.search(r'String ACTIVE_FLAGS_SQL\s*=([^;]+);', source.read_text()).group(1)
sql = ''.join(json.loads(literal) for literal in re.findall(r'"[^"\n]*"', expr))
package = 'com.google.android.ims.library'
acs = 'RcsFlags__acs_url'
upi = 'RcsProvisioning__enable_upi'

with sqlite3.connect(':memory:') as db:
    db.executescript('''
        CREATE TABLE Packages (packageName TEXT, version INTEGER, isSynced INTEGER);
        CREATE TABLE ApplicationStates (packageName TEXT, user TEXT, version INTEGER);
        CREATE TABLE Flags (packageName TEXT, version INTEGER, user TEXT,
            name TEXT, intVal INTEGER, boolVal INTEGER, stringVal TEXT,
            committed INTEGER, partitionId INTEGER);
    ''')
    db.execute('INSERT INTO Packages VALUES (?, 2, 1)', (package,))
    db.execute("INSERT INTO ApplicationStates VALUES (?, '', 2)", (package,))
    db.executemany('INSERT INTO Flags VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)', [
        (package, 1, '', acs, None, None, 'https://old.example.invalid/', 1, 0),
        (package, 2, '', acs, None, None, 'https://active.example.invalid/', 0, 0),
        (package, 2, '', upi, None, 0, None, 0, 0),
        (package, 2, 'account', upi, None, 1, None, 1, 0),
        (package, 3, '', upi, None, 1, None, 1, 0),
        ('another.package', 2, '', upi, None, 1, None, 1, 0),
    ])
    rows = db.execute(sql, (package,)).fetchall()
    assert sorted(rows) == sorted([
        (acs, None, None, 'https://active.example.invalid/'),
        (upi, None, 0, None),
    ]), rows
    db.execute('UPDATE Packages SET isSynced = 0')
    assert not db.execute(sql, (package,)).fetchall(), 'must wait for package sync'
    db.execute('UPDATE Packages SET isSynced = 1, version = 3')
    assert not db.execute(sql, (package,)).fetchall(), 'must wait for application state'
    db.execute('UPDATE ApplicationStates SET version = 3')
    assert db.execute(sql, (package,)).fetchall() == [(upi, None, 1, None)]

print('PASS: carrier flags come from one synced default-user Phenotype version')
