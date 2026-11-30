if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

# Enabled symbolic link (Windows)
export MSYS=winsymlinks:nativestrict

# If exitsts, Load .bash_certificate-authority
if [ -f ~/.bash_certificate-authority ]; then
    . ~/.bash_certificate-authority
fi

# Add PATH ~/bin
case ":$PATH:" in
  *":$HOME/bin:"*) ;;
  *) export PATH="$HOME/bin:$PATH" ;;
esac
