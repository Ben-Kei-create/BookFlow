# 栞（Shiori）App Store メタデータ

Bundle ID: `com.fumiakiMogi777.Shiori`  
SKU: `shiori-ios-1`  
バージョン: 1.0.0（ビルド 1）  
プライマリ言語: 日本語  
カテゴリ: ブック（Books）  
価格: 無料  
年齢制限: 4+  
配信対象: iPhone（iOS 17.0 以降）

---

## 日本語（メイン）

### 名前（30文字以内）
栞

### サブタイトル（30文字以内）
青空文庫を、没入して読む

### キーワード（100文字以内・カンマ区切り）
青空文庫,読書,小説,文学,電子書籍,名作,没入,朗読,パブリックドメイン,日本文学

### プロモーションテキスト（170文字以内）
青空文庫の名作を、静かな背景演出と心地よいページめくりで。アカウント登録なし。読書記録は端末内に保存します。

### 説明
栞は、青空文庫の作品を落ち着いて読むための iPhone アプリです。

ライブラリに並ぶ作品を開き、横めくりでページを進めます。文章の雰囲気に合わせて背景がゆるやかに変わり、ページをめくる感触は端末の触覚で返します。心に残った一節はダブルタップで印を付けられます。

【できること】
・初期収録の名作をすぐに読む
・青空文庫カタログから作品を追加する
・読書記録をマイページで振り返る
・サポートページとプライバシーポリシーをアプリ内から開く

【収録作品について】
収録・追加できる作品は、著作権保護期間が満了したパブリックドメインの作品です。本文は青空文庫（https://www.aozora.gr.jp/）が公開するテキストを取得して表示します。栞は青空文庫の公式アプリではありません。

【プライバシー】
会員登録やログインはありません。読書記録・しおり位置・共感マークは端末内に保存します。開発者の独自サーバーへ個人データを送る機能はありません。作品本文の取得時に、青空文庫のサーバーへ一般的な通信情報（IPアドレスなど）が送られることがあります。

サポート: https://givetex.org/apps/shiori/support  
プライバシーポリシー: https://givetex.org/apps/shiori/privacy

### サポートURL
https://givetex.org/apps/shiori/support

### マーケティングURL
https://givetex.org/apps/shiori/

### プライバシーポリシーURL
https://givetex.org/apps/shiori/privacy

### 著作権
© 2026 GiveTex

---

## English（任意・審査補助）

### Name
Shiori

### Subtitle
Read Aozora Bunko classics

### Keywords
Aozora,reading,novel,literature,ebook,classic,Japanese,public domain,books

### Description
Shiori is an iPhone reader for public-domain works published by Aozora Bunko.

Open a title from the library, turn pages with a horizontal swipe, and keep a local reading log. Background tones follow the mood of the page. Double-tap a passage to leave a quiet mark.

Works available in the app are in the public domain because their copyright term has expired. Body text is fetched from Aozora Bunko (https://www.aozora.gr.jp/). Shiori is not an official Aozora Bunko app.

No account is required. Reading history stays on device. The developer does not operate a server that collects personal data. Fetching a work sends ordinary network information such as an IP address to Aozora Bunko.

Support: https://givetex.org/apps/shiori/support  
Privacy Policy: https://givetex.org/apps/shiori/privacy

---

## App Privacy（App Store Connect チェックリスト）

- トラッキング: なし
- データの収集: なし（Data Not Collected）
- アカウント: なし
- 広告: なし
- 課金 / In-App Purchase: なし（1.0）
- 第三者 SDK（解析・広告）: なし
- 位置情報・連絡先・写真・マイク・カメラ: 使用しない
- 通信: 青空文庫（www.aozora.gr.jp）から作品本文を取得するのみ
- Privacy Manifest: UserDefaults（理由 CA92.1）。トラッキングなし。収集データなし
- 暗号化: `ITSAppUsesNonExemptEncryption = NO`（独自暗号なし。HTTPS のみ）

申告手順:
1. App Store Connect → アプリのプライバシー
2. 「データを収集していますか？」→ いいえ
3. プライバシーポリシー URL に上記 URL を設定

---

## App Review メモ

```
栞（Shiori）は、青空文庫で公開されている作品を読む iPhone アプリです。

■ 著作権（Guideline 4.1 / 5.2）
- 収録作品およびカタログから追加できる作品は、著作権保護期間が満了したパブリックドメイン作品です。
- 本文は青空文庫（https://www.aozora.gr.jp/）の公開テキストをアプリが取得して表示します。
- 栞は青空文庫の公式アプリではなく、青空文庫を装うものでもありません。アプリ内（カタログとマイページ）に帰属とパブリックドメインである旨を表示しています。

■ アカウント・課金
- ログイン、アカウント作成、In-App Purchase、広告はありません。
- 審査用デモアカウントは不要です。

■ 動作確認の手順
1. 初回起動でオンボーディングを完了する
2. ライブラリの作品をタップして読書画面を開く
3. 画面タップでメニューを出し、左上の戻るでライブラリへ戻る
4. 「青空文庫から追加」で未収録の作品（例: 蜘蛛の糸）をダウンロードして開く
5. マイページ下部の「サポート」「プライバシーポリシー」が開けることを確認する

■ 連絡先
https://givetex.org/apps/shiori/support
```

---

## スクリーンショット方針（提出時）

- 必須: 6.9インチ iPhone（1320 × 2868 または 1290 × 2796）
- 推奨カット: ライブラリ / 読書画面 / 青空文庫カタログ / マイページ
- 実機またはシミュレータの実画面を使い、未実装機能を写さない
