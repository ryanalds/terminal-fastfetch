# Terminal: Cientista Maluco

Ghostty + zsh (Oh My Zsh + Powerlevel10k) + fastfetch.

## Restaurar

Requisitos: ghostty, zsh, fastfetch, Oh My Zsh, powerlevel10k, zsh-syntax-highlighting, eza e uma Nerd Font.

```sh
mkdir -p ~/.config/fastfetch ~/.config/ghostty ~/Imagens/terminal
cp config.jsonc ~/.config/fastfetch/config.jsonc
cp ghostty/config ~/.config/ghostty/config
cp zsh/.zshrc zsh/.p10k.zsh ~/
cp image/cientista-maluco-transparente.png ~/Imagens/terminal/
```

O caminho da imagem em `config.jsonc` é absoluto (`/home/ryanalds/...`); ajuste se o usuário for outro.
