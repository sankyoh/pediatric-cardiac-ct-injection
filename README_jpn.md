# 小児心臓CTの解析コード

[English](README.md)

小児心臓CTにおける造影剤注入方法を検討した、2025支援・2026支援のStata解析コードです。データ構造は共通ですが、曝露の定義は年度で異なります。詳細は[CODEBOOK_jpn.md](CODEBOOK_jpn.md)を参照してください。

## ファイル

- [regress.do](regress.do)：8つのアウトカムについて、全体および体重別（3.8 kg以上／未満）の粗解析・調整線形回帰。
- [kappa.do](kappa.do)：2D・3D評価のCohenのKappa係数（重みなし・線形重み・二次重み）。
- [CODEBOOK.md](CODEBOOK.md)：簡単なデータ仕様表（英語）。
- [CODEBOOK_jpn.md](CODEBOOK_jpn.md)：データ仕様表の日本語版。
- [README.md](README.md)：英語の説明。
- [README_jpn.md](README_jpn.md)：その日本語訳。
- [LICENSE](LICENSE)：MITライセンス。
- [CITATION.cff](CITATION.cff)：引用情報。
- [.gitignore](.gitignore)：確認済みの公開ファイルだけをGitの新規登録対象にする設定。

## 使い方

Stata 17以降を使用します。追加パッケージは不要です。

1. 仕様表の変数名を使ったStataデータを非公開の場所に用意します。派生変数も事前に作成してください。
2. 両スクリプトで対象年度を設定します。現在の設定は2026支援です。

| 支援年度 | `regress.do` の入力行 | `kappa.do` の入力設定 |
| --- | --- | --- |
| 2025 | `use df01, clear` | `local dta "df01.dta"` |
| 2026 | `use df01_260822, clear` | `local dta "df01_260822.dta"` |

3. データのある非公開ディレクトリを作業場所にして実行します。以下のパスを使用環境に置き換えてください。メモリ上の作業内容は先に保存してください。

```stata
cd "PATH_TO_PRIVATE_DATA"
set more off
set level 95
do "PATH_TO_CODE/regress.do"
do "PATH_TO_CODE/kappa.do"
```

両スクリプトは独立して実行できます。結果はStataに表示され、`kappa.do`は作業ディレクトリにログも保存します。Excel表の自動出力は行いません。

患者単位のデータとデータ整備コードは公開しません。入力データや生成ログを公開ファイルに含めないでください。変数名と仕様表の対応は確認済みですが、変数名変更後のStataでの再実行は行っていません。

## 引用

- 特定の版（`v1.0.0`）：[https://doi.org/10.5281/zenodo.22232672](https://doi.org/10.5281/zenodo.22232672)
- 全バージョン共通：[https://doi.org/10.5281/zenodo.22232671](https://doi.org/10.5281/zenodo.22232671)

ライセンスと引用用メタデータは[LICENSE](LICENSE)と[CITATION.cff](CITATION.cff)に記載しています。

この9ファイルをレポジトリの最上位に配置します。`.gitignore`はブラウザからの手動アップロードや登録済みファイル、ファイル内容の保護には効かないため、公開前に各ファイルを確認してください。

