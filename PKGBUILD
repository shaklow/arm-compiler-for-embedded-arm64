# Maintainer: CloverGit <clovergit@hotmail.com>

pkgname=arm-compiler-for-embedded
pkgver=6.24
pkgrel=1
pkgdesc='Arm Compiler for Embedded (armclang) - C/C++ compiler for Arm Cortex-M and Cortex-R'
arch=('aarch64')
license=('custom:Commercial')
url='https://developer.arm.com/Tools%20and%20Software/Arm%20Compiler%20for%20Embedded'

depends=('glibc' 'gcc-libs')
options=('!strip' '!debug')

source=("https://artifacts.tools.arm.com/arm-compiler/${pkgver}/19/standalone-linux-armv8l_64-rel.tar.gz")
sha256sums=('5054568401c250177dc15bd6de0246acd503cb2c614bd22c2652dc4b71a7ca4c')

install="${pkgname}.install"

package() {
  cd "${srcdir}"

  install -d "${pkgdir}/opt/arm-compiler-for-embedded"
  install -d "${pkgdir}/usr/bin"

  cp -a --no-preserve=ownership bin include lib license_terms sw "${pkgdir}/opt/arm-compiler-for-embedded/"

  local _tools=('armclang' 'armasm' 'armlink' 'armar' 'armlm' 'fromelf')
  for _tool in "${_tools[@]}"; do
    ln -s "/opt/arm-compiler-for-embedded/bin/${_tool}" "${pkgdir}/usr/bin/${_tool}"
  done

  install -d "${pkgdir}/usr/share/licenses/${pkgname}"
  ln -s "/opt/arm-compiler-for-embedded/license_terms" \
    "${pkgdir}/usr/share/licenses/${pkgname}/license_terms"
}

# vim: set sw=2 ts=2 et:
