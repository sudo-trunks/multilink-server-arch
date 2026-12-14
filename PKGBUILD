# Maintainer: Trunks <rdgzmartin@gmail.com>
#
# MultiLink Server lets the "MultiLink: Remote Keyboard" phone app
# (iOS and Android) act as a wireless keyboard and trackpad for this PC.
#
# The official Linux build (0.3.0) cannot inject input. This package ships a
# rebuild of it that adds a uinput virtual keyboard and trackpad, so it works
# on Wayland compositors such as Hyprland. The app's developer (xumingxun)
# allowed redistributing this Arch build; see LICENSE.

pkgname=multilink-server-bin
pkgver=0.3.0
pkgrel=1
pkgdesc="Desktop server for the MultiLink: Remote Keyboard phone app (wireless keyboard and trackpad, uinput)"
arch=('x86_64')
url="https://xuwuwei.github.io/keyboard-help/"
license=('LicenseRef-MultiLink')
depends=('webkit2gtk-4.1' 'gtk3' 'libsoup3' 'glib2' 'cairo' 'gdk-pixbuf2' 'libayatana-appindicator' 'gcc-libs' 'glibc')
optdepends=('ufw: firewall profile for phones on the local network')
provides=('multilink-server')
conflicts=('multilink-server')
options=('!debug' '!strip')
install=multilink-server.install
# There is no public source tarball. The server binary is a release asset of
# this package's repository. To build, upload MultiLinkServer to a release
# tagged v$pkgver, then build.
source=("MultiLinkServer::https://github.com/sudo-trunks/multilink-server-arch/releases/download/v$pkgver/MultiLinkServer"
        'multilink-server.sh'
        'multilink-server.desktop'
        'multilink-server.svg'
        '70-multilink-uinput.rules'
        'multilink-server-modules.conf'
        'multilink-server.ufw'
        'LICENSE')
sha256sums=('8c0118611b423fba5016bc47bbb090b5fbd8ae4bce00e45de75902240d568ff5'
            'a084e531fc184dcfa86d4cd0c251443b80151936e7011ed50b071bd0be0ab850'
            '674d1aba592706d53c6ef2ac700cb32cb355e0411bdafa19134e1eac551e7209'
            '63a36994ad07de4d37fb4e0c100daa0199e83cf321d24c3735675a0f3ff81d66'
            'f7a770dcf5d7d1ed21f95eb281214dee10c8fc5a7860aea80bd6542db4d76e38'
            'a771c9695d7283f7771adc00b680bd27391e6ac00e9fd026f4796067ee9a87eb'
            'f78cf2693f4f2aaf74b56494cf3659ae07685bc551b0ed67d346e5243a7808bc'
            'e327c11eb3c42e976e1f9337123ec512ecf616aff080c3d149f5eb2ec6bb58dc')

package() {
  install -Dm755 "$srcdir/MultiLinkServer" "$pkgdir/usr/lib/multilink-server/MultiLinkServer"
  install -Dm755 multilink-server.sh "$pkgdir/usr/bin/multilink-server"
  install -Dm644 multilink-server.desktop "$pkgdir/usr/share/applications/multilink-server.desktop"
  install -Dm644 multilink-server.svg "$pkgdir/usr/share/icons/hicolor/scalable/apps/multilink-server.svg"
  install -Dm644 70-multilink-uinput.rules "$pkgdir/usr/lib/udev/rules.d/70-multilink-uinput.rules"
  install -Dm644 multilink-server-modules.conf "$pkgdir/usr/lib/modules-load.d/multilink-server.conf"
  install -Dm644 multilink-server.ufw "$pkgdir/etc/ufw/applications.d/multilink-server"
  install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
