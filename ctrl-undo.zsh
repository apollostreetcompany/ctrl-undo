# ctrl-undo: Never lose a command to Ctrl+C again
# Source this file in your .zshrc

# Save the current command line buffer before Ctrl+C clears it
_ctrl_undo_save() {
  if [[ -n "$BUFFER" ]]; then
    _CTRL_UNDO_SAVED="$BUFFER"
    _CTRL_UNDO_CURSOR="$CURSOR"
  fi
  zle send-break
}

# Restore the last saved buffer with Ctrl+Y
_ctrl_undo_restore() {
  if [[ -n "$_CTRL_UNDO_SAVED" ]]; then
    BUFFER="$_CTRL_UNDO_SAVED"
    CURSOR="${_CTRL_UNDO_CURSOR:-${#BUFFER}}"
  fi
}

zle -N _ctrl_undo_save
zle -N _ctrl_undo_restore
bindkey '^C' _ctrl_undo_save
bindkey '^Y' _ctrl_undo_restore
