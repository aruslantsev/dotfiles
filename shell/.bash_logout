# Demo only: kills ssh-agent when SSH_AGENT_PID is set.
# Do not use with beautiful-shell's shared persistent agent — the first
# interactive bash logout would tear down the agent for other sessions.
if [ -n "${SSH_AGENT_PID:-}" ]; then
	ssh-agent -k
fi
# Clear terminal on logout
clear
