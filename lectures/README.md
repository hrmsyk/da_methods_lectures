# 講義資料：データ同化の理論と実習（全 15 回）

理系の大学院生を対象にした、90 分 × 15 回の講義と演習の資料です。各回が 1 冊の Google Colaboratory ノートブックになっていて、講義の説明、動かして見せる例、穴埋め式の演習、レポート課題、参考文献を含みます。

## 到達目標

- 変分法、カルマンフィルタ系、粒子フィルタを、ベイズ推定という 1 つの枠組みから説明できる
- 主な同化手法の核となる計算を、自分で実装できる
- 機械学習とデータ同化の関係を理解し、組み合わせて使える
- 手法を公平に比べる数値実験を設計し、結果を考察できる

## 前提とする知識

線形代数（固有値、正定値行列）、微分積分（偏微分、常微分方程式）、確率・統計の基礎（正規分布、分散と共分散）。プログラミングは、何かの言語で繰り返しと関数を書いた経験があれば十分です。Julia の文法は第 1 回で必要な分だけ説明します。

## 各回の内容

| 回 | テーマ | 講義の内容 | 演習 | |
|---|---|---|---|---|
| 1 | [データ同化とは何か：Julia と Lorenz-63 モデルに触れる](01_introduction.ipynb) | データ同化の考え方、Lorenz-63、RMSE | RMSE を計算する関数、Lorenz-63 の右辺、オイラー法で積分する | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/01_introduction.ipynb) |
| 2 | [カオスと予測可能性、双子実験](02_chaos_twin.ipynb) | RK4、リヤプノフ指数、双子実験 | RK4 の 1 ステップ、誤差の成長率を見積もる、観測を作る | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/02_chaos_twin.ipynb) |
| 3 | [推定の基礎：最小分散推定とベイズの定理](03_estimation.ipynb) | 最小分散推定、ベイズの定理、カルマンゲイン | スカラーの解析、多変数の解析、Lorenz-63 で 1 回だけ解析する | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/03_estimation.ipynb) |
| 4 | [3 次元変分法（3D-Var）](04_var3d.ipynb) | コスト関数、最適内挿、$\mathbf{B}$ の調整 | コスト関数と勾配、最急降下法で最小化する、3D-Var の同化サイクルを書く、$\mathbf{B}$ の大きさを調整する | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/04_var3d.ipynb) |
| 5 | [接線形モデル・随伴モデル・自動微分](05_adjoint.ipynb) | 接線形・随伴モデル、勾配の検証、自動微分 | オイラー法の接線形モデル、随伴の 1 ステップ、随伴で勾配を求める | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/05_adjoint.ipynb) |
| 6 | [4 次元変分法（4D-Var）](06_var4d.ipynb) | 随伴による勾配、同化窓、多峰性 | コスト関数、随伴モデルによる勾配、最小化して初期値を推定する、窓の長さと精度 | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/06_var4d.ipynb) |
| 7 | [カルマンフィルタと拡張カルマンフィルタ（EKF）](07_kalman.ipynb) | 予報と解析の繰り返し、EKF、インフレーション | カルマンフィルタの 1 サイクル、Lorenz-63 の EKF、インフレーションの調整 | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/07_kalman.ipynb) |
| 8 | [アンサンブルカルマンフィルタ（EnKF）](08_enkf.ipynb) | 標本共分散、摂動観測法、ETKF | 標本共分散と標本誤差、PO 法の解析、ETKF の解析 | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/08_enkf.ipynb) |
| 9 | [局所化と LETKF：Lorenz-96 モデル](09_letkf.ipynb) | 見かけの相関、局所化、LETKF、EnKF-N | 共分散の局所化、LETKF の解析、調整の表を作る | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/09_letkf.ipynb) |
| 10 | [粒子フィルタと非ガウス性](10_particle_filter.ipynb) | 重みの縮退、リサンプリング、次元の呪い、RHF | 重みの更新、系統リサンプリング、粒子フィルタを組み立てる | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/10_particle_filter.ipynb) |
| 11 | [変分法とアンサンブルの融合：ハイブリッド法・反復法・スムーザー](11_hybrid_smoother.ipynb) | ハイブリッド法、4DEnVar、IEnKF、スムーザー | ハイブリッド共分散による解析、観測間隔と反復の効果、過去のアンサンブルを直す | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/11_hybrid_smoother.ipynb) |
| 12 | [モデル誤差と、誤差が成長する方向](12_model_error_aus.ipynb) | モデル誤差、弱拘束 4D-Var、不安定部分空間 | イノベーションからインフレーションを見積もる、QR 分解でリヤプノフ指数を求める、必要な方向の数を確かめる | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/12_model_error_aus.ipynb) |
| 13 | [データから学習する予測モデル](13_data_driven.ipynb) | リッジ回帰、NVAR、リザバーコンピューティング、MLP | リッジ回帰、NVAR の特徴、ESN を作る | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/13_data_driven.ipynb) |
| 14 | [機械学習とデータ同化の融合](14_ml_da.ipynb) | 学習モデルでの同化、同化と学習の反復、物理とのハイブリッド | 予報モデルを関数として渡せる ETKF、同化と学習の反復、どれだけのデータがあれば足りるか | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/14_ml_da.ipynb) |
| 15 | [手法の公平な比較、大気モデルへの応用、最終課題](15_comparison_atmosphere.ipynb) | 公平な比較、大気モデルの結果、最終課題 | 平均・ばらつき・対応のある差、自分で比較実験をする、どの大きさの現象が直ったか | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/hrmsyk/da_methods_lectures/blob/main/lectures/15_comparison_atmosphere.ipynb) |

第 1〜3 回が基礎、第 4〜6 回が変分法、第 7〜9 回がカルマンフィルタ系、第 10〜12 回が発展的な手法、第 13・14 回が機械学習との融合、第 15 回がまとめです。

## 使い方

1. 上の表のボタンで、その回のノートブックを Colab で開く
2. 「ランタイム」→「ランタイムのタイプを変更」で **Julia** を選ぶ
3. 「準備」の 2 つのセルを実行する（初回はインストールとプリコンパイルに数分かかる。授業の開始直後に実行し、待つ間に講義を進める）
4. 上から順に実行し、`TODO` と書かれたセルを完成させる。続くセルが答え合わせをし、✅（正しい）、❌（合わない）、⬜（未完成）を表示する

- 未完成の演習があっても、後のセルは止まらずに実行できます。
- 自分の変更を残すには、「ファイル」→「ドライブにコピーを保存」で保存します。
- 1 冊の実行時間は、計算の部分だけで 20 秒〜1 分半程度です（4 コアの計算機での実測。Colab ではこれより長くかかることがあります）。

## 授業の組み立てと評価の例

- 各ノートブックの冒頭に、90 分の時間配分の目安があります。時間が足りない回は、最後の演習を宿題にしてください。
- 演習には「基礎」と「標準」があります。「基礎」は全員が授業中に終えることを想定しています。
- レポート課題は「基礎」「標準」「発展」の 3 段階です。
- 成績評価の例：毎回の演習 30%、レポート（3 回分を選んで提出）30%、最終課題 40%。最終課題のテーマと評価の観点は、第 15 回にあります。


## 数式と文献

数式の詳しい導出は [解説ドキュメント](../docs/README.md)、手法ごとの詳しい実験は [ノートブック 00〜09](../notebooks/) にあります。
