# Start configuration added by Zim install {{{
#
# User configuration sourced by all invocations of the shell
#

# Define Zim location
: ${ZIM_HOME=${ZDOTDIR:-${HOME}}/.zim}
# }}} End configuration added by Zim install

# Use the macOS ssh-agent forwarded by OrbStack (passphrases stay in the macOS
# Keychain); never start a container agent
if [[ -S /run/host-services/ssh-auth.sock ]]; then
  export SSH_AUTH_SOCK=/run/host-services/ssh-auth.sock
  unset SSH_AGENT_PID
fi

alias skip_env="SKIP_PATCHING_MIGRATION='skip_any_patching_related_migrations'"
alias mig='rails db:migrate'
alias smig='skip_env mig'
