# ISS情報処理室画面 オーバーフロー修正計画

## バグ内容

ISS情報処理室画面の一部でオーバーフローが発生する。特に `ISS LIVE TELEMETRY` 周辺の情報パネルが小さい画面で詰まりやすい。

## 考えられる原因

- `IssControlRoomScreen` の読み込み完了画面が `Column` + `Expanded` で画面高に固定されている。
- 縦幅が小さい端末では、上部ステータス、地球表示、情報パネル、下部ステータスをすべて固定領域内に押し込むため、情報パネル内の `Column` が収まりきらない。
- `ControlPanel` 内で `Spacer` を使っているため、親の高さが不足したときに余白調整が効かず、テキストが圧迫される。

## 対策

- 読み込み完了画面全体を `ListView` で囲み、縦方向にスクロール可能にする。
- `Expanded` を使った高さ固定をやめ、地球表示と情報パネルに `SizedBox` / `ConstrainedBox` で安定した高さを与える。
- `ISS LIVE TELEMETRY` の情報パネルを大きく見せるため、パネルの最小高さとヘッダー文字サイズを上げる。
- `ControlPanel` 内の `Spacer` を削除し、小さい画面でも自然に縦に流れる構造にする。

## 修正対象

- `lib/ui/iss_control_room/screen.dart`
- `lib/ui/iss_control_room/components/control_panel.dart`

## 確認項目

- 小さい画面でもオーバーフローしないこと。
- 画面全体を縦スクロールできること。
- `ISS LIVE TELEMETRY` の情報パネルが以前より大きく表示されること。
- `dart format` と `dart analyze` が通ること。
- `flutter test` が通ること。
