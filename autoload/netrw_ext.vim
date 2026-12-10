function! netrw_ext#CreateFileInMain()
    let l:dir = exists('b:netrw_curdir') ? b:netrw_curdir : getcwd()
    let l:fname = input('New file in ' . fnamemodify(l:dir, ':t') . '/: ')
    if empty(l:fname)
        return
    endif
    
    let l:fullpath = l:dir . '/' . l:fname
    
    call mkdir(fnamemodify(l:fullpath, ':h'), 'p')

    if !filereadable(l:fullpath)
        call writefile([], l:fullpath)
    endif

    if &filetype ==# 'netrw'
        call netrw#LocalBrowseCheck(l:dir)
    endif

    wincmd l
    execute 'edit ' . fnameescape(l:dir . '/' . l:fname)
endfunction

function! netrw_ext#CloseNetrw() abort
    if winnr('$') == 1 && &filetype ==# 'netrw'
        if tabpagenr('$') > 1
            tabclose
        else
            quit
        endif
    endif
endfunction
