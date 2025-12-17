#!/bin/sh
# devops/pip-wrapper.sh

# Use the real pip explicitly
# Note: using python -m pip to avoid recursive calls
python -m pip "$@"

# If the command is install or uninstall, show big colorful message and freeze
case "$1" in
    install|uninstall)
        # Big colorful message
        echo -e "\n\e[1;34m##############################################\e[0m"
        echo -e "\e[1;32m⚡⚡  AUTO-FREEZE ENABLED  ⚡⚡\e[0m"
        echo -e "\e[1;33mRunning pip freeze to update devops/requirements.txt\e[0m"
        echo -e "\e[1;34m##############################################\e[0m\n"

        # Make sure the directory exists
        mkdir -p devops

        # Update requirements
        python -m pip freeze > devops/requirements.txt
        ;;
esac

