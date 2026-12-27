// LibraryViewModel.swift
// ライブラリ画面のViewModel
// 書籍一覧の管理、青空文庫からのダウンロード、サンプルデータを提供

import SwiftUI

/// ライブラリ画面の状態管理ViewModel
@MainActor
final class LibraryViewModel: ObservableObject {

    // MARK: - 公開プロパティ

    /// ダウンロード済み書籍一覧
    @Published var books: [Book] = []

    /// 読み込み中フラグ
    @Published var isLoading = false

    /// エラーメッセージ
    @Published var errorMessage: String?

    // MARK: - 内部依存

    /// 青空文庫パーサー
    private let parser = AozoraBunkoParser()

    // MARK: - 初期化

    init() {
        if !loadPersistedBooks() {
            loadSampleBooks()
            persistBooks()
        }
    }

    // MARK: - サンプルデータ

    /// MVPデモ用のサンプル書籍を読み込む
    private func loadSampleBooks() {
        // 宮沢賢治「銀河鉄道の夜」のサンプル抜粋
        let gingatetsudo = parser.parseFromString(
            text: SampleTexts.gingatetsudoNoYoru,
            title: "銀河鉄道の夜",
            author: "宮沢賢治"
        )

        // 太宰治「走れメロス」のサンプル抜粋
        let hashireMerosu = parser.parseFromString(
            text: SampleTexts.hashireMerosu,
            title: "走れメロス",
            author: "太宰治"
        )

        // 夏目漱石「こころ」のサンプル抜粋
        let kokoro = parser.parseFromString(
            text: SampleTexts.kokoro,
            title: "こころ",
            author: "夏目漱石"
        )

        // 芥川龍之介「羅生門」のサンプル抜粋
        let rashomon = parser.parseFromString(
            text: SampleTexts.rashomon,
            title: "羅生門",
            author: "芥川龍之介"
        )

        books = [gingatetsudo, hashireMerosu, kokoro, rashomon]
    }

    // MARK: - 書籍の追加と読書位置

    /// カタログから取得した作品をライブラリへ追加する
    /// 同じ作品の抜粋がある場合は全文で置き換える
    func addDownloadedBook(_ book: Book) {
        if let aozoraId = book.aozoraId,
           let index = books.firstIndex(where: { $0.aozoraId == aozoraId }) {
            books[index] = book
        } else if let index = books.firstIndex(where: { $0.title == book.title && $0.author == book.author }) {
            books[index] = book
        } else {
            books.append(book)
        }
        persistBooks()
    }

    /// 指定作品が全文ダウンロード済みかどうか
    func hasDownloadedFullText(for entry: AozoraEntry) -> Bool {
        books.contains { $0.aozoraId == entry.aozoraId }
    }

    /// 書籍の現在のページ位置を更新して保存する
    func updateReadingProgress(bookId: UUID, page: Int) {
        if let index = books.firstIndex(where: { $0.id == bookId }) {
            books[index].currentPage = page
            persistBooks()
        }
    }

    // MARK: - 永続化

    private var libraryFileURL: URL {
        let directory = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Shiori", isDirectory: true)
        try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory.appendingPathComponent("library.json")
    }

    @discardableResult
    private func loadPersistedBooks() -> Bool {
        let url = libraryFileURL
        guard FileManager.default.fileExists(atPath: url.path),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Book].self, from: data),
              !decoded.isEmpty
        else { return false }
        books = decoded
        return true
    }

    private func persistBooks() {
        guard let data = try? JSONEncoder().encode(books) else { return }
        try? data.write(to: libraryFileURL, options: [.atomic])
    }
}

// MARK: - サンプルテキスト

/// MVPデモ用のサンプルテキスト（青空文庫の名作抜粋）
enum SampleTexts {

    /// 宮沢賢治「銀河鉄道の夜」抜粋
    static let gingatetsudoNoYoru = """
    「ではみなさんは、そういうふうに川だと云われたり、乳の流れたあとだと云われたりしていたこのぼんやりと白いものがほんとうは何かご承知ですか。」先生は、黒板に吊した大きな黒い星座の図の、上から下へ白くけぶった銀河帯のようなところを指しながら、みんなに問をかけました。

    カムパネルラが手をあげました。それから四五人手をあげました。ジョバンニも手をあげようとして、急いでそのままやめました。たしかにあれがみんな星だと、いつか雑誌で読んだのでしたが、このごろはジョバンニはまるで毎日教室でもねむく、本を読むひまも読む本もないので、なんだかどんなこともよくわからないという気持ちがするのでした。

    ところが先生は早くもそれを見つけたのでした。「ジョバンニさん。あなたはわかっているのでしょう。」ジョバンニは勢いよく立ちあがりましたが、立って見るともうはっきりとそれを答えることができないのでした。ザネリが前の席からふりかえって、ジョバンニを見てくすっとわらいました。

    ジョバンニはまっ赤になってうなずきました。けれどもいつかジョバンニの眼のなかには涙がいっぱいになりました。そうだ僕は知っていたのだ、勉強していたのだと思いながら、もういつの間にか気持ちが沈んでいました。

    「ではわたしが教えてあげましょう。あのぼんやりと白いものは、実は星の集まりなのです。この銀河のなかには、太陽のような星が何億何兆もあるのですから。」

    それからしばらくして、気がつくと、ジョバンニは夜の軽便鉄道の小さな黄いろの電燈のならんだ車室に座っていました。向こうの座席にはカムパネルラが座っていました。

    「カムパネルラ、どこへ行くの？」ジョバンニが聞きました。

    「ぼくもよくわからないんだ。けれどもなんだかいい気持ちだね。」カムパネルラは窓の外を見ながら答えました。

    窓の外には、美しい銀河の野原が広がっていました。天の川の水は青白く静かに流れ、その底にはたくさんの小さな光が瞬いていました。

    「あの光はなんだろう。」ジョバンニが言いました。

    「あれは星の海だよ。みんな光っているんだ。」

    二人は黙って窓の外の、あの美しい光の海を見つめていました。電車は静かに、どこまでも続く銀河の夜を走り続けていました。
    """

    /// 太宰治「走れメロス」抜粋
    static let hashireMerosu = """
    メロスは激怒した。必ず、かの邪智暴虐の王を除かなければならぬと決意した。メロスには政治がわからぬ。メロスは、村の牧人である。笛を吹き、羊と遊んで暮して来た。けれども邪悪に対しては、人一倍に敏感であった。

    きょう未明メロスは村を出発し、野を越え山越え、十里はなれた此のシラクスの市にやって来た。メロスには父も、母も無い。女房も無い。十六の、内気な妹と二人暮しだ。

    この妹は、村のある律気な一牧人を、近々、花婿として迎える事になっていた。結婚式も間近かなのである。メロスは、それゆえ、花嫁の衣裳やら祝宴の御馳走やらを買いに、はるばる市にやって来たのだ。

    先ず、その品々を買い集め、それから都の大路をぶらぶら歩いた。メロスには竹馬の友があった。セリヌンティウスである。今は此のシラクスの市で、石工をしている。その友を、これから訪ねてみるつもりなのだ。

    久しく逢わなかったのだから、訪ねて行くのが楽しみである。歩いているうちにメロスは、まちの様子を怪しく思った。ひっそりしている。もう既に日も落ちて、まちの暗いのは当りまえだが、けれども、なんだか、夜のせいばかりでは無く、市全体が、やけに寂しい。

    「おかしい。」メロスは怒りに燃えて走った。走って走って走り続けた。

    途中、激しい雨が降りだした。濁流が足元を洗う。メロスはそれでも走った。友との約束を守るために。信頼に応えるために。

    日は沈みかけていた。メロスの足は重かった。もう一歩も動けないと思った。けれども、遠くにシラクスの城壁が見えた。

    「走れ。」メロスは自分に言い聞かせた。「走れメロス。お前の中の、最後の力を振り絞れ。」

    そして、メロスは走った。最後の力を振り絞って、夕陽に向かって走り続けた。
    """

    /// 夏目漱石「こころ」抜粋
    static let kokoro = """
    私はその人を常に先生と呼んでいた。だからここでもただ先生と書くだけで本名は打ち明けない。これは世間を憚かる遠慮というよりも、その方が私にとって自然だからである。

    私はその人の記憶を呼び起すごとに、すぐ「先生」といいたくなる。筆を執っても心持は同じ事である。よそよそしい頭文字などはとても使う気にならない。

    私が先生と知り合いになったのは鎌倉である。その時私はまだ若々しい書生であった。暑中休暇を利用して海水浴に行った友達からぜひ来いという端書を受け取ったので、私は多少の金を工面して、出掛けて行った。

    私は毎日海へはいった。古い燻ぶり返った藁葺の小屋についていた硝子戸を開けると、砂の上に古風な水着がぶら下がっていた。私はいつもそれを眺めながら着替えた。

    ある日私は先生と一緒に海に入った。先生は静かに泳いでいた。海は穏やかで、遠くに帆掛け船が見えた。

    「先生、海は好きですか。」私は訊いた。

    先生は少し考えてから答えた。「海は好きだ。けれども、海は時々恐ろしくなる。その深さが恐ろしいのだ。人間の心も同じだよ。表面は穏やかに見えても、その奥底には、暗い深淵が潜んでいる。」

    私はその時、先生の言葉の意味がよくわからなかった。けれども、先生の眼の中に、何か深い悲しみのようなものが光っているのを見た。

    それから私たちは黙って、沈む夕日を眺めていた。海の色が、金色から朱色に変わり、やがて暗い藍色に沈んでいった。
    """

    /// 芥川龍之介「羅生門」抜粋
    static let rashomon = """
    ある日の暮方の事である。一人の下人が、羅生門の下で雨やみを待っていた。

    広い門の下には、この男のほかに誰もいない。ただ、所々丹塗の剥げた、大きな円柱に、蟋蟀が一匹とまっている。羅生門が、朱雀大路にある以上は、この男のほかにも、雨やみをする市女笠や揉烏帽子が、もう二三人はありそうなものである。それが、この男のほかには誰もいない。

    何故かと云うと、この二三年、京都には、地震とか辻風とか火事とか饑饉とか云う災がつづいて起った。そこで洛中のさびれ方は一通りではない。旧記によると、仏像や仏具を打砕いて、その丹がついたり、金銀の箔がついたりした木を、路ばたにつみ重ねて、薪の料に売っていたと云う事である。

    洛中がその始末であるから、羅生門の修理などは、元より誰も捨てて顧る者がなかった。するとその荒れ果てたのをよい事にして、狐狸が棲む。盗人が棲む。とうとうしまいには、引取り手のない死人を、この門へ持って来て、棄てて行くと云う習慣さえ出来た。

    そこで、日の目が見えなくなると、誰でも気味を悪がって、この門の近所へは足ぶみをしない事になってしまったのである。

    下人は、大きな嚔をして、それから、大儀そうに立上った。夕冷えのする京都は、もう火桶が欲しい程の寒さである。風は門の柱と柱との間を、夕闇と共に遠慮なく、吹きぬける。

    闇の中から、何かが現れた。下人は息を呑んだ。門の上の楼から、かすかな光が漏れていた。誰かが、この荒れ果てた門の上にいるのだ。

    下人は、恐る恐る梯子を登った。闇と、腐った匂いと、そして何か得体の知れない恐怖が、彼を包んでいた。
    """
}
