# Sourced for every interactive shell. Config lives in conf.d/, loaded in numeric order.
for file in $ZDOTDIR/conf.d/<->-*.zsh(n); do
  source $file
done
unset file
