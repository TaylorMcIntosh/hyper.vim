
function! autoplete#AutoTabComplete()
    if mode() !=# 'i' || pumvisible()
        return
    endif

    if v:char ==# '>'
        return
    endif

    if v:char ==# '/' || v:char ==# '\'
        call feedkeys("\<C-x>\<C-f>", 'n')
    elseif v:char =~ '\w' && len(&omnifunc) != 0
        call feedkeys("\<C-x>\<C-o>", 'n')
    elseif v:char =~ '\w'
        call feedkeys("\<C-n>", 'n')
    endif
endfunction

