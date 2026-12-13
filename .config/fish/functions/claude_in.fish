function claude_in --description "Run Claude Code in a directory."
	# Leave options after the directory to `claude`
	argparse --stop-nonopt h/help -- $argv
	or return

	if set -q _flag_help
		echo "Usage: claude_in [-h|--help] directory [argument...]"
		echo ""
		echo "Run Claude Code in a directory."
		echo ""
		echo "Arguments:"
		echo "  directory    Directory to run Claude Code in"
		echo "  argument     Zero or more arguments passed to claude"
		echo ""
		echo "Options:"
		echo "  -h/--help  Show this help message"
		return 0
	end

	if test (count $argv) -eq 0
		claude_in --help
		return 0
	end

	pushd "$argv[1]"
	or return
	claude $argv[2..-1]
	set -l result $status
	popd
	return $result
end
