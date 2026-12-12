#!/usr/bin/env python3
"""Install the SMS quarantine and inbox menu hooks on the unmodified smali anchors."""
from pathlib import Path
import sys

MOD = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(MOD.parent / 'tools'))
from smalipatch import patch

MMS = MOD / 'apps/BMms/apktool/smali/com/android/mms'

if __name__ == '__main__':
    patch(str(MMS / 'transaction/SmsReceiverService.smali'), '''    :wave_not_reg_resp

    .line 604
''', '''    :wave_not_reg_resp

    # FEAT(spam): consume only if the assembled SMS is durably saved outside TelephonyProvider
    invoke-static {p0, v7}, Lcom/android/mms/transaction/WaveSpam;->quarantineSms(Landroid/content/Context;[Landroid/telephony/SmsMessage;)Z

    move-result v0

    if-eqz v0, :wave_not_spam

    return-void

    :wave_not_spam
    .line 604
''')
    for name, line in [('ConversationList', 803), ('MailBoxMessageList', 697)]:
        end = f'    .line {line}\n'
        sig = '    invoke-virtual {v0, v' + ('2' if line == 803 else '1') + ', p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V\n\n'
        patch(str(MMS / f'ui/{name}.smali'), sig + end, sig + '''    # FEAT(spam): separate inbox, not a filter over the stock thread list
    invoke-static {p0, p1}, Lcom/android/mms/ui/WaveSpamUi;->addMenu(Landroid/app/Activity;Landroid/view/Menu;)V

''' + end)
