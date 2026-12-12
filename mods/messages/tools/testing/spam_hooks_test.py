#!/usr/bin/env python3
"""Verify that quarantine gates all stock SMS delivery, not just the database insert."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SMALI = ROOT / 'apps/BMms/apktool/smali/com/android/mms'

source = (SMALI / 'transaction/SmsReceiverService.smali').read_text()
receive = source.split('.method private handleSmsReceived(', 1)[1].split('.end method', 1)[0]
assert receive.index('->getMessagesFromIntent(') < receive.index('->onIncomingSms(')
assert receive.index('->onIncomingSms(') < receive.index('->quarantineSms(')
assert receive.index('->quarantineSms(') < receive.index('->getSmsPreferStoreLocation(')
assert receive.index(':wave_not_spam\n') < receive.index('->saveMessageToIcc(')
assert receive.index(':wave_not_spam\n') < receive.index('->saveMessageToPhone(')
assert receive.index(':wave_not_spam\n') < receive.index('->blockingUpdateNewIccMessageIndicator(')
assert receive.split('->quarantineSms(', 1)[1].splitlines()[1:8] == [
    '', '    move-result v0', '', '    if-eqz v0, :wave_not_spam', '', '    return-void', '',
]
assert source.count('->quarantineSms(') == 1
for name in ('ConversationList', 'MailBoxMessageList'):
    source = (SMALI / f'ui/{name}.smali').read_text()
    hook = 'WaveSpamUi;->addMenu('
    assert source.count(hook) == 1
    assert hook in source.split('.method public onCreateOptionsMenu(')[1].split('.end method')[0]
print('SMS quarantine precedes stock phone/SIM/notification paths; both inbox menus have Spam')
