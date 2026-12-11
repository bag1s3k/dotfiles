if status is-interactive; and type -q flatpak
    for app in (flatpak list --app --columns=application | sort -u)
        set -l name (string split '.' $app)[-1]
        set name (string lower $name)

        if not type -q $name
            alias $name "flatpak run $app"
        end
    end
end
