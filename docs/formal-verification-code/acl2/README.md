## ACL2

- 実施: 可。conda-forgeのSBCL 2.6.11（micromamba経由、無料）で公式
  GitHub `acl2/acl2`（無料）をソースビルドした。版表示は
  `ACL2 Version 8.7+ (a development snapshot based on ACL2 Version 8.7)`、
  Git commit `bc7a8b2c1cd54eaec5e833bdde89013e67d77fd0`。
- 成果物: `core.lisp`、`acl2.log`。
- 定理数: 12（核11項目＋errataの対偶形1。ほかにencapsulateの制約定理2）。
  実行ログに `Q.E.D.` 14件、`FAILED` なし。
- 再実行: `saved_acl2 < core.lisp`（終了コードは失敗時も0のため、
  ログの `FAILED` 有無で判定する）。
- 符号化: 命題はboolean値、特殊例関係と不動点の写像・距離は
  `encapsulate` の未解釈関数。反例模型は具体値 `t, t, nil`。
  主張そのものの真偽は証明しておらず、定義・前提からの含意、
  反例模型、無矛盾性のみ。
