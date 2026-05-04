package pl.droidsonroids.dor.starter.flutter

import android.content.Context
import androidx.appcompat.app.AppCompatDelegate
import androidx.core.os.LocaleListCompat
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {

    override fun attachBaseContext(newBase: Context) {

        val FLUTTER_LANGUAGE_KEY = "flutter.current_language"

        val FLUTTER_PREFS_NAME = "FlutterSharedPreferences"


        val prefs = newBase.getSharedPreferences(FLUTTER_PREFS_NAME, Context.MODE_PRIVATE)
        val languageCode = prefs.getString(FLUTTER_LANGUAGE_KEY, null)

        if (languageCode != null) {

            val appLocale: LocaleListCompat = LocaleListCompat.forLanguageTags(languageCode)

            AppCompatDelegate.setApplicationLocales(appLocale)
        }

        super.attachBaseContext(newBase)
    }
}