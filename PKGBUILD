# Maintainer: beddiaftrav-sys
pkgname=pcp-pmv
pkgver=1.0.0
pkgrel=1
pkgdesc="Copy and move files in the terminal with a beautiful progress bar"
arch=('any')
url="https://github.com/beddiaftrav-sys/pcp-pmv"
license=('MIT')
depends=('python' 'python-rich')
conflicts=('pcp')  # Performance Co-Pilot also ships /usr/bin/pcp
source=("$pkgname-$pkgver.tar.gz::$url/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('7566b386549ebdd3fbdfb1cca7fd9854f137d14925639d09cc4b822ea99a94d9')

package() {
    cd "$pkgname-$pkgver"
    install -Dm755 pcp "$pkgdir/usr/bin/pcp"
    ln -s pcp "$pkgdir/usr/bin/pmv"
    install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
    install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"
}
