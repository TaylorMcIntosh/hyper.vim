setlocal statusline=\ 
setlocal conceallevel=2 
setlocal concealcursor=nvic
setlocal cursorlineopt=line
setlocal cursorline

nnoremap <silent><buffer> s <CMD>call netrw_ext#OpenSplitWindow("s")<CR>
nnoremap <silent><buffer> v <CMD>call netrw_ext#OpenSplitWindow("v")<CR>
nnoremap <silent><buffer> % :call netrw_ext#CreateFileInMain()<CR>
nnoremap <silent><buffer> a :call netrw_ext#ToggleDotfiles()<CR>

nnoremap <silent> <C-t> :call netrw_ext#ToggleTerm()<CR>
nnoremap <silent><buffer> <C-e> :call netrw_ext#ExecFileInNetrw()<CR>

call timer_start(0, {-> netrw_ext#HighlightModifiedInNetrw()})
