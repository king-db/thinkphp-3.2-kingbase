#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 || ! ${1:-} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    printf '%s\n' '用法：bash build.sh <适配包版本> <输出目录>' >&2
    exit 2
fi

version=$1
package_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
repo_root=$(cd -- "$package_dir/../.." && pwd -P)
mkdir -p -- "$2"
output_dir=$(cd -- "$2" && pwd -P)
archive="$output_dir/thinkphp32-kingbase-$version.zip"
if [[ -e "$archive" || -L "$archive" ]]; then
    printf '输出文件已存在：%s\n' "$archive" >&2
    exit 1
fi

stage=$(mktemp -d "$output_dir/.thinkphp32-kingbase.XXXXXXXX")
trap 'rm -rf -- "${stage:?}"' EXIT

# 从发布索引生成包清单，安装依赖、自动加载与命令入口只维护一份。
php -r '
    $index = json_decode(file_get_contents($argv[1]), true);
    if (!isset($index["packages"]["kingbase/thinkphp32-kingbase"][$argv[2]])) {
        fwrite(STDERR, "Composer 索引未登记该适配包版本。" . PHP_EOL);
        exit(1);
    }
    $package = $index["packages"]["kingbase/thinkphp32-kingbase"][$argv[2]];
    unset($package["version"], $package["dist"]);
    $manifest = json_encode($package, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);
    if ($manifest === false || file_put_contents($argv[3], $manifest . PHP_EOL) === false) {
        exit(1);
    }
' "$package_dir/packages.json" "$version" "$stage/composer.json"

driver="$repo_root/ThinkPHP/Library/Think/Db/Driver"
package_driver="$stage/src/Think/Db/Driver"
install -d -- "$package_driver/Kingbase" "$stage/bin"
install -m 0644 -- "$driver/Kingbase.class.php" "$package_driver/"
for class in DialectInterface Metadata Mysql Oracle ResultTypeConverter Sqlsrv; do
    install -m 0644 -- "$driver/Kingbase/$class.class.php" "$package_driver/Kingbase/"
done
install -m 0755 -- "$repo_root/bin/kingbase-doctor" "$stage/bin/"
install -m 0644 -- "$package_dir/LICENSE" "$stage/LICENSE"
install -m 0644 -- "$repo_root/ThinkPHP/LICENSE.txt" "$stage/ThinkPHP-LICENSE.txt"

(cd -- "$stage" && zip -q -r package.zip composer.json LICENSE ThinkPHP-LICENSE.txt bin src)
ln -- "$stage/package.zip" "$archive"
printf '已构建 %s\n' "$archive"
