## PVS

- 実施: 可。PVS 8.1.6（公式GitHub SRI-CSL/PVSリリース
  `pvs8.1.6-20261210-linux-x86_64.tgz`、無料）を取得し実行した。
  `pvs --version` の表示は `PVS Version 8.1`。
- 成果物: `core.pvs`（ProofLite形式で証明スクリプトを埋め込み）、
  `core.prf`、`core.summary`、`proveit.log`。
- 定理数: 12（核11項目＋errataの対偶形1）。`proveit core.pvs` の結果は
  `Theory totals: 12 formulas, 12 attempted, 12 succeeded`。
- 再実行: PVS展開先を `$PVS` として `$PVS/proveit core.pvs`。
- 符号化: 命題は `bool`、特殊例関係は `[nat, nat -> bool]`、不動点一意性は
  距離関数 `d` と写像 `f` を量化した論理核そのまま。主張そのものの真偽は
  証明しておらず、定義・前提からの含意、反例模型（TRUE/TRUE/FALSE）、
  無矛盾性のみ。
