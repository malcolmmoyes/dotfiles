#!/bin/bash

FILES='vim vimrc minttyrc bashrc profile'
DIR=~/dotfiles
OLD_DIR=~/.olddotfiles

mkdir -p $OLD_DIR
for FILE in $FILES; do
    mv ~/.$FILE $OLD_DIR/
    ln -s $DIR/$FILE ~/.$FILE
done

cd $DIR
# vim plugins
git clone https://github.com/VundleVim/Vundle.vim.git $DIR/vim/bundle/Vundle.vim
vim +BundleInstall +qall
