if status is-interactive
  # Aliases
  alias yeet='yay -Rns'
  
  # Themes
  fish_config theme choose catppuccin-mocha
  
  # Autostart
  if uwsm check may-start && uwsm select; then
  	exec uwsm start default
  end

  command -q zoxide; and zoxide init fish | source
  set -gx STARSHIP_CONFIG ~/.config/starship/starship.toml
  command -q starship; and starship init fish | source
end
set -gx PATH "$HOME/.source/bin" $PATH
fish_add_path -g "$HOME/.local/bin"
