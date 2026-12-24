#include <windows.h>

constexpr DWORD kShortcutKeyReleaseWaitMs = 1000;
constexpr LPARAM kMonitorPowerOff = 2;
constexpr UINT kBroadcastTimeoutMs = 1000;

// デスクトップロック & モニタ電源 OFF ツール
// ショートカットキーに登録して使用することを想定
// ロックを開始できない場合は、モニタ電源を OFF にせず終了コード 1 を返す
int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR lpCmdLine, int nShowCmd) {
    Sleep(kShortcutKeyReleaseWaitMs);

    if (!LockWorkStation()) {
        return 1;
    }

    SendMessageTimeout(HWND_BROADCAST, WM_SYSCOMMAND, SC_MONITORPOWER, kMonitorPowerOff, SMTO_ABORTIFHUNG, kBroadcastTimeoutMs, nullptr);

    return 0;
}
