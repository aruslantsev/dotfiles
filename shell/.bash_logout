# Stop ssh agent, don't use it with beautiful-shell.
if [ ! -z $SSH_AGENT_PID ]; then
	ssh-agent -k
fi
# Clear terminal on logout
clear
