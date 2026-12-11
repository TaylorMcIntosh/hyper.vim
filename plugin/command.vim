" Auto Tab Completion
autocmd InsertCharPre * call autoplete#AutoTabComplete()    

" netrw "
autocmd FileType netrw nnoremap <buffer> s <CMD>call netrw_ext#OpenSplitWindow("s")<CR>
autocmd FileType netrw nnoremap <buffer> v <CMD>call netrw_ext#OpenSplitWindow("v")<CR>

" HTML & PHP "
autocmd FileType html,php inoremap <expr><buffer> > AutoTagCompletion()
autocmd FileType html,php inoremap <buffer> < <
autocmd FileType php      inoremap <buffer> <? <? ?><left><left><left>
autocmd FileType html,php inoremap ! <!DOCTYPE html><CR><html lang="en"><CR><head><CR><meta charset="UTF-8"><CR><meta name="viewport" content="width=device-width, initial-scale=1.0"><CR><title>HTML DOCUMENT</title><CR></head><CR><body><CR><header></header><CR><main></main><CR><footer></footer><CR></body><CR></html>

