if status is-interactive
	echo " "
    # 1. Rastgele G-Man sözü (Tam Sarı)
    set -l gman_file "$HOME/.config/fish/gman_sozleri.txt"
    if test -f $gman_file
        set -l secilen_soz (shuf -n 1 $gman_file)
        set_color bryellow
        echo "$secilen_soz - G-Man"
        # 2. Ayırıcı Çizgi (Sözün uzunluğu kadar çizgi çeker)
	echo " "
        set_color normal
    end

    # 3. Fastfetch
    fastfetch
end

# Starship (Şekilli giriş yeri) her zaman en altta kalsın
starship init fish | source
alias güncelle='sudo apt update || true && sudo apt upgrade -y && flatpak update'
alias temizle='sudo apt autoremove && sudo apt autoclean -y && flatpak uninstall --unused'
alias yükle='sudo apt install'
alias fyükle='flatpak install'
alias sil='sudo apt remove'
alias fsil='flatpak remove'
alias kapa='poweroff'
alias söyle='echo'
