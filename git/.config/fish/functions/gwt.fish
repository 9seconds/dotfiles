#!/usr/bin/env fish

function gwt -d 'Just to another working tree'
  if git rev-parse --is-inside-work-tree &>/dev/null
    cd $(git wt list | 9s-fzf --nth 1 --accept-nth 1 '--prompt=working tree> ')
  end
end
