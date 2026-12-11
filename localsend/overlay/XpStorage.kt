package org.localsend.localsend_app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Environment
import android.provider.DocumentsContract
import com.xp3.common.ui.Card
import com.xp3.common.ui.CardGrant
import io.flutter.plugin.common.MethodChannel
import java.io.File

/** XP3800's Android 8.1 scoped access grant; never targets primary storage. */
internal class XpStorage(private val activity: Activity) {
    companion object { const val REQUEST = 7301 }
    private var grantResult: MethodChannel.Result? = null

    private fun card(): File? = Card.root(activity)?.takeIf {
        Environment.isExternalStorageRemovable(it) &&
            Environment.getExternalStorageState(it) == Environment.MEDIA_MOUNTED
    }

    private fun status(): String {
        val card = card() ?: return "missing"
        return if (CardGrant.tree(activity, card) == null) "grant" else "ready"
    }

    fun setup(result: MethodChannel.Result) {
        if (grantResult != null) {
            result.error("SD_BUSY", "SD card permission is already open.", null)
            return
        }
        try {
            when (val state = status()) {
                "grant" -> {
                    val intent = CardGrant.ask(activity)
                        ?: error("Android cannot open the SD card permission prompt.")
                    activity.startActivityForResult(intent, REQUEST)
                    grantResult = result
                }
                else -> result.success(state)
            }
        } catch (e: Exception) {
            result.error("SD_GRANT", e.message, null)
        }
    }

    fun answered(code: Int, data: Intent?) {
        val result = grantResult ?: return
        grantResult = null
        try {
            CardGrant.answered(activity, code, data)
            result.success(status())
        } catch (e: Exception) {
            result.error("SD_GRANT", "Android did not grant SD card access.", null)
        }
    }

    // Reject offers before the sender starts uploading when the card is not writable.
    fun destination(): String {
        val card = card() ?: error("Insert a writable SD card to receive files.")
        val tree = CardGrant.tree(activity, card) ?: error("Allow SD card access before receiving files.")
        var dir = card
        for (name in listOf("Download", "LocalSend")) {
            val parent = CardGrant.document(tree, card, dir)
            val wanted = File(dir, name)
            val doc = CardGrant.document(tree, card, wanted)
            if (!isDirectory(tree, parent, doc)) {
                val made = DocumentsContract.createDocument(
                    activity.contentResolver, parent, DocumentsContract.Document.MIME_TYPE_DIR, name
                ) ?: error("Cannot create SD card/Download/LocalSend.")
                if (CardGrant.file(card, made) != wanted) {
                    DocumentsContract.deleteDocument(activity.contentResolver, made)
                    error("Cannot create SD card/Download/LocalSend: a file is in the way.")
                }
            }
            dir = wanted
        }
        return tree.toString()
    }

    // Oreo throws when a direct query names a document that does not yet exist.
    private fun isDirectory(tree: Uri, parent: Uri, wanted: Uri): Boolean {
        val document = DocumentsContract.Document.COLUMN_DOCUMENT_ID
        val mime = DocumentsContract.Document.COLUMN_MIME_TYPE
        val childId = DocumentsContract.getDocumentId(wanted)
        val children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, DocumentsContract.getDocumentId(parent))
        val rows = activity.contentResolver.query(children, arrayOf(document, mime), null, null, null)
            ?: error("Cannot read the SD card directory.")
        rows.use {
            while (it.moveToNext()) {
                if (it.getString(0).equals(childId, ignoreCase = true)) {
                    check(it.getString(1) == DocumentsContract.Document.MIME_TYPE_DIR) {
                        "Cannot create SD card/Download/LocalSend: a file is in the way."
                    }
                    return true
                }
            }
        }
        return false
    }

    // Android 8.1's picker traps the D-pad on an empty Recent view and its drawer
    // can't be reached without touch, so sending starts where folders are items:
    // the card's top folder, or the phone's Download when there is no card.
    fun pickerStart(): Uri = DocumentsContract.buildDocumentUri(
        "com.android.externalstorage.documents",
        card()?.let { "${it.name}:" } ?: "primary:${Environment.DIRECTORY_DOWNLOADS}",
    )

    fun completedPath(value: String): String? {
        val card = card() ?: return null
        val granted = CardGrant.tree(activity, card) ?: return null
        val uri = Uri.parse(value)
        if (uri.authority != granted.authority ||
            DocumentsContract.getTreeDocumentId(uri) != DocumentsContract.getTreeDocumentId(granted)) return null
        val file = CardGrant.file(card, uri)
        val folder = File(card, "Download/LocalSend")
        return if (file != folder && CardGrant.on(folder, file)) file.absolutePath else null
    }

    fun handle(method: String, result: MethodChannel.Result) {
        try {
            when (method) {
                "xpCardStatus" -> result.success(status())
                "xpCardSetup" -> setup(result)
                "xpCardDestination" -> result.success(destination())
                else -> result.notImplemented()
            }
        } catch (e: Exception) {
            result.error("SD_CARD", e.message ?: "Cannot access the SD card.", null)
        }
    }
}
