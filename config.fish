if status is-interactive
    # Commands to run in interactive sessions can go here

    # Directorios con ejecutables en mi cuenta.
    fish_add_path --path ~/bin ~/go/bin

    # Restore emacs keybindings removed in Fish 4.1.0.
    # See https://github.com/fish-shell/fish-shell/issues/12122
    bind alt-backspace backward-kill-word
    bind ctrl-alt-h backward-kill-word
    bind ctrl-backspace backward-kill-token
    bind alt-delete kill-word
    bind ctrl-delete kill-token

    # Damos medio segundo para que una pulsación de ESC se interprete como
    # la tecla Alt.
    set -g fish_escape_delay_ms 500

    # Permitimos que less procese algunos archivos binarios.
    lesspipe | source

    if type -q podman
        podman completion fish | source
    end

    if not fish_is_root_user
        # kubectl puede ser un ejecutable local o estar dentro de minikube.
        if not type -q kubectl
            if type -q minikube
                alias kubectl="minikube kubectl --"
            end
        end

        if type -q kubectl
            kubectl completion fish | source
        end
    end
end
