package com.example.frontend

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val BROWSER_CHANNEL = "com.example.frontend/browser"
        private const val BRAVE_PACKAGE = "com.brave.browser"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, BROWSER_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "openInBraveCustomTab") {
                    val url = call.argument<String>("url") ?: ""
                    val useCustomTab = call.argument<Boolean>("useCustomTab") ?: true
                    if (url.isBlank()) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    result.success(openInBrave(url, useCustomTab))
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun openInBrave(url: String, useCustomTab: Boolean): Boolean {
        return try {
            val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url)).apply {
                setPackage(BRAVE_PACKAGE)
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                if (useCustomTab) {
                    val extras = Bundle().apply {
                        putBinder("android.support.customtabs.extra.SESSION", null)
                    }
                    putExtras(extras)
                    putExtra("android.support.customtabs.extra.ENABLE_URLBAR_HIDING", true)
                    putExtra("android.support.customtabs.extra.TOOLBAR_COLOR", 0xFF0F0F0F.toInt())
                    putExtra("android.support.customtabs.extra.TITLE_VISIBILITY", 1)
                    putExtra("android.support.customtabs.extra.SHARE_MENU_ITEM", false)
                }
            }
            if (intent.resolveActivity(packageManager) != null) {
                startActivity(intent)
                true
            } else {
                false
            }
        } catch (_: Exception) {
            false
        }
    }
}
