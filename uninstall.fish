#!/usr/bin/fish

set config $HOME/.config
set packages (pwd)/packages

for package in $packages/*/
    set -l name (basename $package)

    rm -f $config/$name
    echo "Removed symlink for $name!"
end
