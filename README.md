# monitor-off
[![日本語](https://img.shields.io/badge/lang-日本語-red)](README.md)
[![English](https://img.shields.io/badge/lang-English-blue)](README.en.md)
[![Release](https://img.shields.io/github/v/release/aviscaerulea/monitor-off)](https://github.com/aviscaerulea/monitor-off/releases/latest)
[![License](https://img.shields.io/github/license/aviscaerulea/monitor-off)](LICENSE)
[![Build](https://github.com/aviscaerulea/monitor-off/actions/workflows/release.yml/badge.svg)](https://github.com/aviscaerulea/monitor-off/actions/workflows/release.yml)

デスクトップをロックし、モニタの電源を OFF にする Windows 用のツールです。
実行ファイルは 1 つだけで、追加のランタイムは要りません。

## 機能

- デスクトップのロック：実行したとき、デスクトップをロックする
- モニタ電源 OFF：デスクトップをロックしたとき、モニタの電源を OFF にする
- ウィンドウ非表示：画面に何も出さずに動き、処理を終えると終了する

## インストール

### 動作要件

- Windows 10/11（x64）

### 手順

#### リリースの ZIP から

[リリースページ](https://github.com/aviscaerulea/monitor-off/releases/latest)から `monitor-off-windows-x86_64.zip` をダウンロードします。
展開して出てくる `monitor-off.exe` を任意のフォルダーに置けば使えます。

#### Scoop から

[Scoop](https://scoop.sh/) を使う場合は、バケットを追加してインストールします。

```powershell
scoop bucket add aviscaerulea https://github.com/aviscaerulea/scoop-bucket
scoop install monitor-off
```

## 使い方

`monitor-off.exe` を実行するか、ショートカットキーに登録して使います。
実行すると 1 秒待ってから動くので、その間にショートカットキーから指を離してください。

```powershell
monitor-off.exe
```

## 制限事項

- ロックを開始できない場合は、モニタの電源を OFF にせず、終了コード 1 で終了する
