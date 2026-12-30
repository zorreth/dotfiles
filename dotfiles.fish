#!/usr/bin/fish

set config $HOME/.config
set packages (pwd)/packages

function link_packages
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
end

function unlink_packages
    for package in $packages/*/
        set -l name (basename $package)

        rm -f $config/$name
        echo "Removed symlink for $name!"
    end
end

if test "$argv[1]" = link -o (count $argv) -eq 0
    link_packages
else if test "$argv[1]" = unlink
    unlink_packages
else
    echo "Usage: ./dotfiles.fish [link|unlink]" >&2
    return 1
end
