" When a new file is created, create it in the main window
function! netrw_ext#CreateFileInMain()
    let l:file = netrw#Call('NetrwBrowseChgDir', 1, netrw#Call('NetrwGetWord'))
    if empty(l:file) || isdirectory(l:file)
        return
    endif

    let l:main_win = 0
    for l:w in range(1, winnr('$'))
        let l:b = winbufnr(l:w)
        if getbufvar(l:b, '&buftype') ==# '' && getbufvar(l:b, '&filetype') !=# 'netrw'
            let l:main_win = l:w
            break
        endif
    endfor

    if l:main_win > 0
        execute l:main_win . 'wincmd w'
    else
        rightbelow vnew
    endif
    execute 'edit ' . fnameescape(l:dir . '/' . l:fname)
endfunction

" Safely Close Explore Window On Quit 
function! netrw_ext#CloseNetrw() abort
    if winnr('$') == 1 && &filetype ==# 'netrw'
        if tabpagenr('$') > 1
            tabclose
        else
            quit
        endif
    endif
endfunction
