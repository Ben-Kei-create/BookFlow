// AppLinks.swift
// App Store / アプリ内で使う公式URLと青空文庫の帰属表示

import Foundation

/// 栞の公開ページと法令・審査向けの定型文
enum AppLinks {
    /// サポートページ
    static let support = URL(string: "https://givetex.org/apps/shiori/support")!

    /// プライバシーポリシー
    static let privacy = URL(string: "https://givetex.org/apps/shiori/privacy")!

    /// アプリ紹介ページ
    static let marketing = URL(string: "https://givetex.org/apps/shiori/")!

    /// 青空文庫公式
    static let aozoraBunko = URL(string: "https://www.aozora.gr.jp/")!

    /// 収録作品の権利関係（Guideline 5.2 向け）
    static let publicDomainNotice = """
    収録作品は、著作権保護期間が満了したパブリックドメインの作品です。本文は青空文庫（https://www.aozora.gr.jp/）が公開するテキストを取得して表示しています。栞は青空文庫の公式アプリではありません。
    """
}
