function gcm --wraps='git checkout main' --description 'alias gcm=git checkout main'
  git checkout master $argv; 
end
