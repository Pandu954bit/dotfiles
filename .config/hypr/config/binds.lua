-- ==========================================
-- ULTRAFOCUS MASTER CONFIG (LUA FORMAT)
-- ==========================================
local mainMod = "SUPER"
local noctCall = "noctalia msg "

-- Kecerahan Layar (parameter pertama hanya string nama tombol)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))

-- Volume Suara
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"))

-- ==========================================
-- 1. APLIKASI DASAR & LAUNCHER
-- ==========================================
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("rofi -show window"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("spotify"))

-- ==========================================
-- 2. ULTRAFOCUS APPS (Bebas Bentrok)
-- ==========================================
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("kitty -e nvim"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("kitty -e emacs"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd("kitty -e ani-cli"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("kitty -e cinebox"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("steam -bigpicture"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("nautilus --new-window"))

-- ==========================================
-- 3. MANAJEMEN JENDELA (Window Management)
-- ==========================================
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-- Pindah Fokus (Arrow Keys)
hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }))

-- ==========================================
-- 4. WORKSPACES (1 sampai 0)
-- ==========================================
-- Fungsi penentu kode angka agar tidak bentrok dengan layout keyboard
local function digitCode(d)
    return "code:" .. (d == 0 and 19 or (9 + d))
end

for i = 1, 10 do
    local key = i % 10
    -- Mod + [1-0]: Pindah Workspace
    hl.bind(mainMod .. " + " .. digitCode(key), hl.dsp.focus({ workspace = tostring(i) }))
    
    -- Mod + Shift + [1-0]: Bawa jendela ke Workspace
    hl.bind(mainMod .. " + SHIFT + " .. digitCode(key), hl.dsp.window.move({ workspace = tostring(i) }))
end

-- ==========================================
-- 5. HARDWARE & SISTEM
-- ==========================================
-- Audio (Kembali ke Noctalia untuk menghindari delay)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume mute"))

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))

-- Screenshot (Area)
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))


-- ==========================================
-- 6. MEMINDAHKAN JENDELA (SWAP) & FOKUS
-- ==========================================
-- Mod + SHIFT + Panah: Menukar posisi jendela (Swap)
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.swap({ direction = "down" }))

-- Opsi tambahan: Mod + SHIFT + Tab untuk pindah ke jendela berikutnya (seperti Alt+Tab)
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.window.cycle_next())


-- ==========================================
-- 7. SCREENSHOT (Area, Fullscreen, Window)
-- ==========================================
-- 1. Mod + Print: Screenshot Area (Klik dan drag)
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))

-- 2. Mod + SHIFT + Print: Screenshot Fullscreen (Seluruh layar)
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("grim - | wl-copy"))

-- 3. Mod + ALT + Print: Screenshot Jendela Aktif
hl.bind(mainMod .. " + ALT + Print", hl.dsp.exec_cmd("grim -g \"$(hyprctl activewindow -j | jq -r '.at[0:2] | map(tostring) | join(\",\")') $(hyprctl activewindow -j | jq -r '.size[0:2] | map(tostring) | join(\"x\")')\" - | wl-copy"))


