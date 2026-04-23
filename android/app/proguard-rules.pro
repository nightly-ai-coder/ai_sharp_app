-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception

-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

-dontwarn io.**
-keep class com.tencent.** { *; }
-keep class org.bouncycastle.** { *; }
-keep class it.sauronsoftware.** { *; }

-keep class cn.hutool.** { *; }
-dontwarn cn.hutool.**

-keep class org.apache.http.entity.** { *; }
-keep class org.apache.http.** { *; }
-dontwarn org.apache.http.**
