package com.example.notion_app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/**
 * Reschedules **zoned** date/time notifications after reboot. See [BootRescheduleRunner].
 */
class BootCompletedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val action = intent.action ?: return
        if (action != Intent.ACTION_BOOT_COMPLETED &&
            action != "android.intent.action.QUICKBOOT_POWERON" &&
            action != "com.htc.intent.action.QUICKBOOT_POWERON"
        ) {
            return
        }
        BootRescheduleRunner.schedule(context)
    }
}
