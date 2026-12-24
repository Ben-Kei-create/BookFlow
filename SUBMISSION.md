# 栞 (Shiori) — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- SwiftPMのライブラリ（Package.swift）のままではアプリとしてビルド・申請できないため、XcodeGen の project.yml でアプリ＋テストのターゲットに作り替え（Package.swiftは削除。存在しない Utilities フォルダを指していて元々ビルドが通らない状態でした）
- Info.plist：armv7 を arm64 に、バージョンを project.yml から取るように、暗号化申告 NO を追加
- 起動画面が参照している色 kinari を Assets に追加
- 仮アプリアイコン（1024px）と PrivacyInfo.xcprivacy（UserDefaults 利用の申告つき）を追加
- テストの import を ShioriCore → Shiori に変更
- サブスク（没入モード）のコードは画面から呼ばれていないため 1.0 では課金なし

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/BookFlow.git && cd BookFlow && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. cd Shiori && xcodegen generate
3. `open Shiori.xcodeproj`（Shiori フォルダ内） → 実機かシミュレータで起動確認
4. 確認点：
- ライブラリに初期の4冊が並ぶか
- 青空文庫カタログから1冊ダウンロードし、文字化けせずに読めるか（Shift_JIS）
- 読書画面のページめくり・背景演出・ハプティクス
- オンボーディング；マイページの読書記録が再起動後も残るか
5. Product > Archive → Distribute（バージョン 1.0.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.Shiori`）

## 本人の作業として残っているもの
- cd Shiori で xcodegen generate を実行（project.yml は Shiori フォルダ内）
- App Store Connect でアプリ登録（Bundle ID 上記）
- サポートURL・プライバシーポリシーURL（GiveTeX に /apps/shiori/ のページ案を別ブランチで用意、公開は確認後）
- スクリーンショット（6.9インチ）
- アイコンは仮（絵文字ベース）
- Appのプライバシー：データ収集なし（青空文庫から本文を取得するだけ）
