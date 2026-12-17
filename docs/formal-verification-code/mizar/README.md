## Mizar

- 実施: 可（ただし公式バイナリは不可、ソースビルドで実施）。
  公式配布（mizar.uwb.edu.pl）Mizar 8.1.15 / MML 5.106.1517 の
  Linux版はi386静的リンクで、本環境ではseccompにより
  `Bad system call`（SIGSYS、終了159）で起動できない。
  そのためFree Pascal 3.2.2 x86_64（公式配布、無料）でMizarソース
  （GitHub `digama0/mizar-system`、GPL）から `makeenv` / `verifier` /
  `errflag` / `addfmsg` を64bitビルドし、公式配布のMMLデータベース
  （`MIZFILES`）に対して検証した。ビルドした検証器の版表示は
  `Mizar Ver. 8.1.12` で、データベース側は8.1.15向けMML 5.106.1517。
  この版差のもとでエラーなしを確認した点は明記しておく。
- 成果物: `core.miz`、`mizf.log`。
- 定理数: 12（核11項目＋errataの対偶形1）。`mizf core` で
  `Time of mizaring: 0:00`、エラー（`core.err`）なし。
- 再実行: 64bitビルドした各実行ファイルをPATHに置き、
  `MIZFILES=<公式配布のshare> mizf core`。
- 符号化: 命題はXBOOLEANの `TRUE`/`FALSE` 値、主権とerrata警告は
  `'not'`、pin解決は `a * 7919` を直接記述（新規関数記号は記事用
  語彙ファイルが要るため）。不動点一意性は距離の値 `m, n` への抽象化
  （`m = n` が固定点条件から来る部分は前提として明示）。
  主張そのものの真偽は証明しておらず、定義・前提からの含意、
  反例模型、無矛盾性のみ。
