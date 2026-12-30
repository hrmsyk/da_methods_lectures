# データ同化の理論と実習：学生用資料

大学院の授業「データ同化の理論と実習」（全 15 回）で使う、講義・演習のノートブックと、Julia パッケージ `DAMethods.jl` です。

**[講義の一覧とシラバスはこちら](lectures/README.md)**。各回の「Open In Colab」ボタンから始めてください。

## はじめかた

1. [講義の一覧](lectures/README.md) から、その回のノートブックを Colab で開く
2. 「ランタイム」→「ランタイムのタイプを変更」で **Julia** を選ぶ
3. 「準備」の 2 つのセルを実行する（初回は数分かかる）
4. 自分の変更を残すには、「ファイル」→「ドライブにコピーを保存」で保存する

## 中身

| フォルダ | 内容 |
|---|---|
| [lectures/](lectures/README.md) | 講義と演習のノートブック（15 回分）、シラバス |
| [docs/](docs/README.md) | 数式の導出と参考文献の解説 |
| [notebooks/](notebooks/) | 手法ごとの詳しい実験のノートブック（予習・復習、最終課題の参考用） |
| `src/`、`ext/` | パッケージ `DAMethods.jl` のソースコード |
| `results/`、`figures/` | 保存してある実験結果と図 |

パッケージだけを使うときは、Julia で次のように入れます。

```julia
using Pkg
Pkg.add(url="https://github.com/hrmsyk/da_methods_lectures")
```

解説の中に出てくる `scripts/` の実験スクリプトは、このリポジトリには含めていません。
