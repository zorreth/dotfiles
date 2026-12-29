#!/usr/bin/fish

set config $HOME/.config
set packages (pwd)/packages

mkdir -p $config

for package in $packages/*/
    set -l name (basename $package)

    if test -d $config/$name -a ! -L $config/$name
        set -l hash (openssl rand -hex 8)

        echo "Found existing $name configuration, moving it into $name.$hash.old"
        mv $config/$name $config/$name.$hash.old
    end

    ln -sfn $packages/$name $config/$name
    echo "Created symlink for $name!"
end
