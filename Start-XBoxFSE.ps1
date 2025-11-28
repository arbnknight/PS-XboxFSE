# 1) Define a tiny helper to send key events via user32.dll
Add-Type @"
using System;
using System.Runtime.InteropServices;

public class KeySender {
    [DllImport("user32.dll", SetLastError=true)]
    public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);
}
"@

function Send-KeyDown([byte]$vk) {
    [KeySender]::keybd_event($vk, 0, 0, [UIntPtr]::Zero)
}

function Send-KeyUp([byte]$vk) {
    [KeySender]::keybd_event($vk, 0, 2, [UIntPtr]::Zero)
}

# 2) Send Win+F11 to toggle FSE on
$VK_WIN = 0x5B   # Left Windows key
$VK_F11 = 0x7A   # F11

Send-KeyDown $VK_WIN
Send-KeyDown $VK_F11
Start-Sleep -Milliseconds 50
Send-KeyUp   $VK_F11
Send-KeyUp   $VK_WIN
