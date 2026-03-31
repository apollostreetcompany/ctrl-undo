# ctrl-undo: Never lose a command to Ctrl+C again
# Source this file in your .bashrc

_ctrl_undo_saved=""

# Save the current readline buffer before Ctrl+C clears it
_ctrl_undo_save() {
  _ctrl_undo_saved="$READLINE_LINE"
  _ctrl_undo_cursor="$READLINE_POINT"
  READLINE_LINE=""
  READLINE_POINT=0
}

# Restore the last saved buffer with Ctrl+Y
_ctrl_undo_restore() {
  if [[ -n "$_ctrl_undo_saved" ]]; then
    READLINE_LINE="$_ctrl_undo_saved"
    READLINE_POINT="${_ctrl_undo_cursor:-${#READLINE_LINE}}"
  fi
}

bind -x '"\C-c": _ctrl_undo_save'
bind -x '"\C-y": _ctrl_undo_restore'
