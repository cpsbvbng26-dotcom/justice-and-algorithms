## Metamath

- 実施: 可。公式GitHub `metamath/metamath-exe`（無料）をgccで
  ソースビルドした。版表示は `Metamath - Version 0.200.pre 17-Aug-2026`。
  ライブラリは公式 `metamath/set.mm`（develop、52,319,057 bytes）。
- 成果物: `core.mm`（冒頭で `$[ set.mm $]` をインクルード）、
  `metamath.log`。
- 定理数: 12（核11項目＋errataの対偶形1）。set.mmと同ディレクトリに
  置いて `read core.mm` の後、各定理に `verify proof <label>` を実行し、
  全件エラーなし（ログにラベルが列挙される）。
- 再実行: `metamath` 起動後 `read core.mm`、
  `verify proof nobility-*` 等。set.mm全体の `verify proof *` は
  実行していない（核12定理のみ検証）。
- 符号化: 命題変数 `ph ps ch th` が各項目の命題に対応し、反例模型は
  `T. T. F.`、識別子一致はクラス等式の対称性、pin決定性は
  `oveq1`（等しい引数は演算結果も等しい）、不動点一意性は
  `ph = (x = y)`、`ps = 分離不等式` への抽象化（前提として明示）。
  主張そのものの真偽は証明しておらず、定義・前提からの含意、
  反例模型、無矛盾性のみ。
