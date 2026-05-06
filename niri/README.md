# Configuración de Niri - Arch Linux

Configuración completa y usable de **Niri** (Wayland scrollable-tiling compositor) orientada a programación y uso diario.

---

## 1) Componentes principales

| Componente | Programa | Archivo de config |
|---|---|---|
| Compositor | Niri | `~/.config/niri/config.kdl` |
| Terminal 1 | Kitty | `~/.config/kitty/kitty.conf` |
| Terminal 2 | Ghostty | `~/.config/ghostty/config` |
| Barra | Waybar | `~/.config/waybar/` |
| Launcher | Rofi (Wayland) | `~/.config/rofi/` |
| Notificaciones | Mako | `~/.config/mako/config` |
| Fondo de pantalla | Swaybg | Script en `scripts/set-random-wallpaper.sh` |
| Bloqueo de pantalla | Swaylock | Script en `scripts/lock-screen.sh` |
| Idle / Ahorro energía | Swayidle | `config.kdl` (spawn-at-startup) |
| Autenticación (Polkit) | polkit-gnome | `/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1` |
| Keyring | GNOME Keyring | `gnome-keyring-daemon` |
| Portapapeles | wl-clipboard | Instalado (usado por apps) |
| Fuentes | FiraCode Nerd Font | `ttf-firacode-nerd` |

---

## 2) Paquetes instalados

Desde repositorios oficiales:

```bash
sudo pacman -S --needed \
  kitty ghostty rofi-wayland polkit-gnome gnome-themes-extra \
  libnotify ttf-firacode-nerd wl-clipboard \
  adw-gtk-theme mako swaybg swayidle swaylock waybar \
  pipewire wireplumber pipewire-pulse playerctl brightnessctl pavucontrol \
  xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-gnome
```

> **Nota:** `xorg-xwayland` ya estaba instalado y se mantiene para compatibilidad con apps X11 (VSCode, Discord, Steam, juegos).

---

## 3) Cómo funciona el arranque

Niri levanta automáticamente estos procesos al iniciar sesión (ver `spawn-at-startup` en `config.kdl`):

1. **waybar** - Barra superior.
2. **mako** - Daemon de notificaciones.
3. **swayidle** - Apaga las pantallas después de **15 minutos** de inactividad.
4. **set-random-wallpaper.sh** - Elige un wallpaper de `wallpapers/` (o fondo negro si está vacío).
5. **polkit-gnome-authentication-agent-1** - Ventanas de autenticación para instaladores, montar discos, etc.
6. **gnome-keyring-daemon** - Guarda contraseñas (WiFi, Git, etc.).

---

## 4) Wallpapers

Los fondos de pantalla se almacenan en:

```
~/.config/niri/wallpapers/
```

Soporta formatos: `.jpg`, `.jpeg`, `.png`, `.webp`, `.bmp`.

- Al iniciar sesión, Niri elige uno al azar de esa carpeta.
- Para cambiar el wallpaper en caliente: `Mod+Shift+B`.
- Para agregar más: simplemente copiá imágenes a esa carpeta y presioná `Mod+Shift+B`.

> Actualmente hay un wallpaper de prueba (`default.jpg`) descargado de Safebooru. Reemplazalo por los que quieras.

---

## 5) Atajos de teclado nuevos / modificados

Además de los atajos por defecto de Niri, se agregaron:

| Atajo | Acción |
|---|---|
| `Mod+T` | Abre **Kitty** (terminal) |
| `Mod+D` | Abre **Rofi** (lanzador de apps) |
| `Super+Alt+L` | Bloquea pantalla con **swaylock** |
| `Mod+Shift+Q` | Abre el **menú de sistema** (Rofi centrado) |
| `Mod+Shift+B` | Cambia a un **wallpaper aleatorio** |
| `Mod+Shift+E` | Cierra sesión (confirmación de Niri) |
| `Mod+Shift+P` | Apaga los monitores manualmente |

> **Tip:** El menú de sistema se puede abrir también haciendo click en el ícono `⏻` del Waybar.

Los atajos multimedia y de brillo (PipeWire, brightnessctl) siguen funcionando como en la config anterior.

---

## 6) Menú de sistema (Power Menu)

Se abre con `Mod+Shift+Q` o click en el ícono `⏻` de Waybar.

Opciones disponibles:
- ` Bloquear` → `swaylock`
- ` Cerrar sesión` → `niri msg action quit`
- ` Reiniciar` → `systemctl reboot`
- ` Apagar` → `systemctl poweroff`

El tema visual está en `~/.config/rofi/power-menu.rasi`.

---

## 7) Cambiar entre Kitty y Ghostty

Por defecto, `Mod+T` abre **Kitty**. Para usar **Ghostty**, editá `~/.config/niri/config.kdl`:

```kdl
// Cambiar esto:
Mod+T hotkey-overlay-title="Open a Terminal: kitty" { spawn "kitty"; }

// Por esto:
Mod+T hotkey-overlay-title="Open a Terminal: ghostty" { spawn "ghostty"; }
```

Luego reiniciá Niri o recargá la config (`niri msg action reload-config`).

Ambas terminales comparten una paleta de colores oscura coherente con el resto del sistema.

---

## 8) Notificaciones (Mako)

- Posición: esquina **superior derecha**.
- Click en una notificación: la cierra.
- `makoctl dismiss` / `makoctl restore` se pueden usar desde scripts.
- En Waybar hay un ícono `󰂚` que al hacer click dispara `makoctl dismiss`.

Config: `~/.config/mako/config`.

---

## 9) Tema oscuro para aplicaciones GTK

Se configuró el tema oscuro global mediante `gsettings`:

```bash
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
gsettings set org.gnome.desktop.interface icon-theme "Papirus"
```

Apps como Nautilus, Gedit, GParted, etc., deberían respetar el modo oscuro. Si alguna app legacy no lo respeta, se puede forzar con la variable de entorno `GTK_THEME=Adwaita-dark`.

---

## 10) Agentes de autenticación (Polkit)

Si alguna vez te apareció un error del tipo *"No polkit authentication agent found"* al instalar algo desde una app gráfica o al montar un disco, eso ya está solucionado.

`polkit-gnome-authentication-agent-1` se inicia automáticamente con Niri y se encarga de mostrar las ventanas de contraseña.

---

## 11) Portapapeles (wl-clipboard)

`wl-clipboard` está instalado. Proporciona:
- `wl-copy` → copiar al portapapeles de Wayland.
- `wl-paste` → pegar desde el portapapeles.

Ejemplo de uso:
```bash
echo "hola" | wl-copy           # copia "hola"
wl-paste > archivo.txt          # pega a un archivo
```

> Si querés historial de portapapeles, considerá instalar `cliphist` y agregar `wl-paste --watch cliphist store` al arranque de Niri.

---

## 12) Waybar

La barra muestra:
- **Izquierda:** Workspaces dinámicos de Niri (índices).
- **Centro:** Título de la ventana activa.
- **Derecha:** Audio (PipeWire), Red, Notificaciones, Reloj, Menú de sistema.

Config: `~/.config/waybar/config`
Estilo: `~/.config/waybar/style.css`

Para reiniciar Waybar manualmente:
```bash
bash ~/.config/niri/scripts/restart-waybar.sh
```

---

## 13) XWayland

`xorg-xwayland` ya estaba instalado. Se mantiene activo porque varias apps lo necesitan:
- **VSCode** (a veces tiene glitches en Wayland nativo).
- **Discord / Vesktop** (depende de la configuración).
- **Steam y juegos** (todos usan X11).

No requiere configuración extra.

---

## 14) Troubleshooting

### No se ven los íconos en Waybar o Rofi

Asegurate de tener las fuentes instaladas:
```bash
pacman -Q ttf-firacode-nerd ttf-nerd-fonts-symbols noto-fonts noto-fonts-emoji
```

### Rofi no se abre o tira error

Verificá que esté instalado el paquete `rofi-wayland` (no `rofi` solo, que es para X11):
```bash
pacman -Q rofi-wayland
```

### No aparecen notificaciones

Verificá que `mako` esté corriendo:
```bash
pgrep -x mako
```
Si no está, iniciarlo manualmente:
```bash
mako &
```

### El agente de autenticación (polkit) no funciona

Verificá que el archivo exista:
```bash
ls /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1
```
Si no existe, reinstalá `polkit-gnome`.

### Swayidle no apaga la pantalla

Verificá que `swayidle` esté corriendo:
```bash
pgrep -a swayidle
```
Debería mostrar: `swayidle -w timeout 900 niri msg action power-off-monitors`

Para probar manualmente:
```bash
niri msg action power-off-monitors
```
(Mover el mouse o tocar una tecla vuelve a encenderlas.)

### Wallpaper no cambia

Si la carpeta `~/.config/niri/wallpapers/` tiene imágenes pero no cambian, probá correr el script manualmente:
```bash
bash ~/.config/niri/scripts/set-random-wallpaper.sh
```

---

## 15) Estructura de esta config

```
~/.config/
├── niri/
│   ├── config.kdl              # Config principal de Niri
│   ├── README.md               # Este archivo
│   ├── wallpapers/
│   │   └── default.jpg         # Wallpaper de prueba
│   └── scripts/
│       ├── lock-screen.sh      # Bloqueo con swaylock
│       ├── power-menu.sh       # Menú de sistema vía Rofi
│       ├── restart-waybar.sh   # Reinicia Waybar
│       └── set-random-wallpaper.sh  # Cambia wallpaper aleatorio
├── waybar/
│   ├── config                  # Config de Waybar (módulos Niri)
│   └── style.css               # Estilos oscuros
├── rofi/
│   ├── config.rasi             # Tema del launcher de apps
│   └── power-menu.rasi         # Tema del menú de sistema
├── mako/
│   └── config                  # Notificaciones oscuras
├── kitty/
│   └── kitty.conf              # Terminal Kitty
└── ghostty/
    └── config                  # Terminal Ghostty
```

---

## 16) Próximos pasos sugeridos

- Agregar más wallpapers a `~/.config/niri/wallpapers/`.
- Probar **Ghostty** y decidir si reemplaza a Kitty como terminal por defecto.
- Si usás `cliphist` para historial de portapapeles, instalalo (`yay -S cliphist`) y agregá `wl-paste --type text --watch cliphist store` al `spawn-at-startup`.
- Personalizar el power menu en `~/.config/rofi/power-menu.rasi` si querés otros colores.
- Si usás múltiples monitores, descomentá y ajustá la sección `output` en `config.kdl`.

---

*Configuración armada para Niri en Arch Linux. Última actualización: Mayo 2026.*
