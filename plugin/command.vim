let s:saved_t_ve = &t_ve

" Auto Tab Completion
autocmd InsertCharPre * call autoplete#AutoTabComplete()    

" misc "
autocmd TerminalOpen * setlocal statusline=\ TERMINAL\ 
autocmd BufWritePost * redraw | echo "Saved: " . expand('%:t')

" netrw TREE "
autocmd FileType netrw nnoremap <buffer> s <CMD>call netrw_ext#OpenSplitWindow("s")<CR>
autocmd FileType netrw nnoremap <buffer> v <CMD>call netrw_ext#OpenSplitWindow("v")<CR>
autocmd FileType netrw nnoremap <silent><buffer> % :call netrw_ext#CreateFileInMain()<CR>
autocmd FileType netrw nnoremap <silent><buffer> <C-d> :call netrw_ext#ToggleDotfiles()<CR>

autocmd FileType netrw let g:netrw_chgwin = 2
autocmd FileType netrw setlocal statusline=\ 
autocmd FileType netrw setlocal conceallevel=2 concealcursor=nvic
autocmd FileType netrw syntax match NetrwCustomBar /|/ containedin=netrwTreeBar conceal cchar=│

autocmd BufEnter * if &filetype ==# 'netrw' | let &t_ve = '' | endif
autocmd BufLeave,VimLeave * let &t_ve = s:saved_t_ve

autocmd VimEnter,TabNew * Lexplore | wincmd p
autocmd BufLeave * if &filetype ==# 'netrw' | let g:netrw_chgwin = 2 | endif
autocmd WinEnter * call timer_start(0, {-> netrw_ext#CloseNetrw()})

autocmd FileType netrw call timer_start(0, {-> netrw_ext#HighlightModifiedInNetrw()})
autocmd InsertCharPre * call timer_start(0, {-> netrw_ext#HighlightModifiedInNetrw()})
autocmd BufEnter,BufWritePost,TextChanged,TextChangedI * call netrw_ext#HighlightModifiedInNetrw()

" HTML & PHP "
autocmd FileType html,php inoremap <expr><buffer> > AutoTagCompletion()
autocmd FileType html,php inoremap <buffer> < <
autocmd FileType php      inoremap <buffer> <? <? ?><left><left><left>
autocmd FileType html,php inoremap ! <!DOCTYPE html><CR><html lang="en"><CR><head><CR><meta charset="UTF-8"><CR><meta name="viewport" content="width=device-width, initial-scale=1.0"><CR><title>HTML DOCUMENT</title><CR></head><CR><body><CR><header></header><CR><main></main><CR><footer></footer><CR></body><CR></html>

