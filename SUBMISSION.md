# 栞 (Shiori) — 申請前チェック

状態: App Store 提出用のコード準備まで完了。**この環境では Xcode ビルドをしていません。** Mac 上でビルド・Archive・提出してください。

## この提出ブランチで入れたもの
- 本番アプリアイコン（1024×1024、透過なし RGB）
- デプロイメントターゲット iOS 17.0、暗号化申告 `ITSAppUsesNonExemptEncryption = NO`
- PrivacyInfo.xcprivacy（UserDefaults / CA92.1、トラッキングなし、収集データなし）
- 未接続のメモボタン削除、ダウンロード失敗時のエラー表示
- ライブラリと読書位置の端末内保存
- マイページとカタログにサポート / プライバシー / 青空文庫・パブリックドメインの表示
- App Store 用メタデータ（`AppStore_Metadata.md`）

## Mac / Xcode での手順
1. `git fetch && git checkout cursor/app-store-release-1179`（マージ後は提出用ブランチ）
2. `cd Shiori && xcodegen generate`
3. `open Shiori.xcodeproj`
4. Signing & Capabilities で Team `7R927F3U4V` と Bundle ID `com.fumiakiMogi777.Shiori` を確認
5. 実機またはシミュレータで起動確認
   - オンボーディングを完了できるか
   - ライブラリに初期の4冊が並ぶか
   - 青空文庫カタログから1冊ダウンロードし、文字化けせずに読めるか
   - 読書画面のページめくり・背景演出・ハプティクス
   - 戻ったあと読書位置が残るか、再起動後もライブラリと読書記録が残るか
   - マイページのサポート / プライバシーポリシーが Safari で開くか
6. Product > Archive → Distribute（バージョン 1.0.0 / ビルド 1）

## App Store Connect で残っている作業
- アプリ登録（Bundle ID 上記）
- `AppStore_Metadata.md` の文言・URL を転記
- App のプライバシー: データ収集なし
- スクリーンショット（6.9インチ）
- 審査メモにパブリックドメイン / 青空文庫の説明を貼る
- 輸出コンプライアンス: 独自暗号なし

## 公開URL
- サポート: https://givetex.org/apps/shiori/support
- プライバシーポリシー: https://givetex.org/apps/shiori/privacy
- 紹介ページ: https://givetex.org/apps/shiori/
