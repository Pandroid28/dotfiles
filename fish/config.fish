if status is-interactive
    # Commands to run in interactive sessions can go here
    alias cls="clear"
    alias ll="ls -lh --color=auto"
    alias ..="cd .."
    alias home="cd /root/home"
    alias fishConfig="nano /root/.config/fish/config.fish"
    set -x PATH $PATH /usr/bin
    function fish_right_prompt
    	# Espacio libre
    	set disk_free (df -h / | awk 'NR==2 {print $4}')
    	# Estado del último comando
    	if test $status -eq 0
        	set status_symbol "✔"
    	else
        	set status_symbol "✘"
    	end
    	echo -n "💾 $disk_free free $status_symbol "
    end
    alias g="git"
    alias gs="git status"
    alias gb="git branch"
    alias gc="git commit"
    alias gp="git push"
    alias gl="git log --oneline --graph --all"
    alias gar="git remote add"
    alias gpushU "git push -u orgin"
    function mkclean
    	make clean
    end

starship init fish | source
end
