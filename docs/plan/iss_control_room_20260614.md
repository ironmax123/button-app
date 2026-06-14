# ISS 情報処理室画面 実装計画

## 目的

「ロボットですか？」の回答後、「使えます」の場合だけ次画面へ遷移し、急に映画に出てくるCIAの情報処理室のようなサイバーチックなISS監視画面を表示する。

## 要件

- 既存の「使えません」はそのまま残す。
- 「はい」を押した場合は `使えません` を大きく表示し、遷移しない。
- 「いいえ」を押した場合は `使えます` を表示したあと、次画面へ遷移する。
- 遷移先ではISSの現在位置をAPIから取得する。
- 遷移先は黒背景、ネオンカラー、情報パネル、地球、ISS位置マーカーを使って「情報処理室」感を出す。
- AppBarは追加しない。

## API

- `https://api.wheretheiss.at/v1/satellites/25544`
- 取得する主な値
  - `latitude`
  - `longitude`
  - `altitude`
  - `velocity`
  - `visibility`
  - `timestamp`

## 実装方針

- 参照リポジトリ `pochipochi-tsudoi/handson_pub_dev` の構成を参考に、UI、Provider、Model、Router を分ける。
- `pubspec.yaml` に `go_router` と通信ライブラリを追加する。
  - 参照リポジトリは `dio` を使っているため、今回は `dio` を採用する。
  - 既存で `hooks_riverpod` / `flutter_hooks` が入っているため、状態管理はRiverpod寄せにする。
- `main.dart` は `ProviderScope` で `MyApp` を包む。
- `MaterialApp` は `MaterialApp.router` に変更し、画面遷移を `router/` に集約する。
- ISS API取得は画面内に直書きせず、`provider/` 経由に分ける。
- APIレスポンスは `model/` に型として定義する。
- 画面単位の状態と初期取得は `ui/iss_control_room/view_model.dart` に置く。
- API成功時は、緯度・経度から地球UI上のISSマーカー位置を簡易計算して表示する。
- API失敗時は、画面の雰囲気を壊さずに「SIGNAL LOST」風のエラー表示にする。
- 既存の `HomeButtons` は以下の動作に変更する。
  - `はい`: `使えません` を表示。
  - `いいえ`: `使えます` を表示し、短い間を置いて `IssControlRoomScreen` に遷移。

## 参照アーキテクチャの反映

参照リポジトリは、細かすぎるRepository層までは作らず、以下の粒度で責務を分けている。

```txt
ui/
  screen.dart
  view_model.dart
  components/
provider/
  dio/
  feature/
model/
  feature/
router/
```

今回のアプリでは、この形を以下のように小さく適用する。

```txt
lib/
  main.dart
  app.dart
  router/
    router.dart
  model/
    iss/
      model.dart
  provider/
    dio/
      provider.dart
    iss/
      provider.dart
  ui/
    home/
      screen.dart
      components/
        buttons.dart
    iss_control_room/
      screen.dart
      view_model.dart
      components/
        control_panel.dart
        cyber_earth.dart
        status_strip.dart
```

既存の `lib/ui/home.dart` と `lib/ui/components/buttons.dart` は、参照リポジトリに合わせて `lib/ui/home/screen.dart` と `lib/ui/home/components/buttons.dart` に寄せる。
参照リポジトリと同じく、`riverpod_generator` / `freezed` / `json_serializable` を使い、`*.g.dart` と `*.freezed.dart` を生成する。

生成コード対象:

- `provider/dio/provider.dart`
  - `@riverpod` でAPIクライアントを提供する。
  - `provider.g.dart` を生成する。
- `provider/iss/provider.dart`
  - `@riverpod` NotifierでISS API取得処理を提供する。
  - `provider.g.dart` を生成する。
- `model/iss/model.dart`
  - `freezed` と `json_serializable` でISS APIレスポンスを型定義する。
  - `model.freezed.dart` と `model.g.dart` を生成する。
- `ui/iss_control_room/view_model.dart`
  - `@riverpod` ViewModelでISS画面の非同期Stateを管理する。
  - `view_model.freezed.dart` と `view_model.g.dart` を生成する。

## 画面デザイン

- 背景は黒に近い色。
- 地球は円形グラデーションではなく、Flutterの図形描画でネオン感のある球体風にする。
- ISS位置は発光する小さな点とラベルで表示する。
- 情報パネルに `LAT`, `LON`, `ALT`, `VEL`, `VISIBILITY` を表示する。
- 下部に映画風のステータスメッセージを表示する。
  - 例: `ORBITAL RESPONSE RECEIVED`
  - 例: `ANSWER ROUTED TO LOW EARTH ORBIT`

## 確認項目

- `はい` で次画面に遷移しないこと。
- `いいえ` で `使えます` 表示後に次画面へ遷移すること。
- ISS APIの値が画面に表示されること。
- API失敗時も画面が崩れないこと。
- `dart format` と `dart analyze` が通ること。
