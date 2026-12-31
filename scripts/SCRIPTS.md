```bash
bash -c 'f=$(xplr /usr/share/applications) && [ -n "$f" ] && d="$HOME/.local${f#/usr}" && mkdir -p "${d%/*}" && { [ -e "$d" ] || cp "$f" "$d"; } && micro -colorscheme simple "$d"'
```
Choose desktop entry from `/usr/share/applications` and edit a copy of it in `~/.local/share/applications`.  
**Warning:** exit `micro` with Ctrl+Q.  
Needs `bash`, `micro`, and `xplr`.