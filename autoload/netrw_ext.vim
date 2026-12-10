" When a new file is created, create it in the main window
function! netrw_ext#CreateFileInMain() abort
    let l:dir = get(b:, 'netrw_curdir', getcwd())
    let l:fname = input('New file in ' . fnamemodify(l:dir, ':t') . '/: ')
    if empty(l:fname)
        return
    endif
 
    let l:fullpath = l:dir . '/' . l:fname
    
    call mkdir(fnamemodify(l:fullpath, ':h'), 'p')

    if !filereadable(l:fullpath)
        call writefile([], l:fullpath)
    endif

    if &filetype ==# 'netrw'    " Updates Lexplore menu
        call netrw#LocalBrowseCheck(l:dir)
    endif

    let l:main_win = 0          " Finds The 'Main' Window
    for l:w in range(1, winnr('$'))
        let l:b = winbufnr(l:w)
        if getbufvar(l:b, '&buftype') ==# '' && getbufvar(l:b, '&filetype') !=# 'netrw'
            let l:main_win = l:w
            break
        endif
    endfor
    
    " Had an If / Else Before, To check if netrw was last window open
    " Though Other Functionality would close it regardless
    execute l:main_win . 'wincmd w'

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
