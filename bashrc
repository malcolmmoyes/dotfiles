export EDITOR=/usr/bin/vim

test -s ~/.localrc && . ~/.localrc || true

test -s /usr/share/virtualenvwrapper/virtualenvwrapper.sh && . /usr/share/virtualenvwrapper/virtualenvwrapper.sh || true


if [ -d ~/bin ] ; then
    PATH=~/bin:$PATH
fi

PS1='$? \[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
