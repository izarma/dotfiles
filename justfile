default:
    @just --list

# Move configs from ~/.config into the repo and stow them
add +names:
    ./dots add {{names}}

# Unstow packages without deleting their repo copies
drop +names:
    ./dots drop {{names}}

# Restow all packages, or only the named packages
sync *names:
    ./dots sync {{names}}

# Show packages, layout kinds, and stow status
list:
    ./dots list

# Commit changes and push
save *msg:
    ./dots save {{msg}}
