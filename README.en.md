# monitor-off
[![日本語](https://img.shields.io/badge/lang-日本語-red)](README.md)
[![English](https://img.shields.io/badge/lang-English-blue)](README.en.md)
[![Release](https://img.shields.io/github/v/release/aviscaerulea/monitor-off)](https://github.com/aviscaerulea/monitor-off/releases/latest)
[![License](https://img.shields.io/github/license/aviscaerulea/monitor-off)](LICENSE)
[![Build](https://github.com/aviscaerulea/monitor-off/actions/workflows/release.yml/badge.svg)](https://github.com/aviscaerulea/monitor-off/actions/workflows/release.yml)

A Windows tool that locks the desktop and turns off the monitor.
It is a single executable and needs no additional runtime.

## Features

- Desktop lock: When run, locks the desktop
- Monitor power off: When the desktop is locked, turns off the monitor
- No window: Runs without showing anything on screen and exits as soon as it is done

## Installation

### Requirements

- Windows 10/11 (x64)

### Steps

#### From the release ZIP

Download `monitor-off-windows-x86_64.zip` from the [releases page](https://github.com/aviscaerulea/monitor-off/releases/latest).
Extract it and put `monitor-off.exe` in any folder.

#### From Scoop

If you use [Scoop](https://scoop.sh/), add the bucket and install the app.

```powershell
scoop bucket add aviscaerulea https://github.com/aviscaerulea/scoop-bucket
scoop install monitor-off
```

## Usage

Run `monitor-off.exe`, or assign it to a keyboard shortcut.
It waits one second before acting, so release the shortcut keys during that time.

```powershell
monitor-off.exe
```

## Limitations

- If the lock cannot be started, the tool leaves the monitor on and exits with code 1
