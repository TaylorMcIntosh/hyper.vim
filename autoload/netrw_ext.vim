" Finds The Main Window
function! netrw_ext#FindMainWindow() 
    let l:main_win = 0
    for l:w in range(1, winnr('$'))
        let l:b = winbufnr(l:w)
        if getbufvar(l:b, '&buftype') ==# '' && getbufvar(l:b, '&filetype') !=# 'netrw'
            let l:main_win = l:w
            break
        endif
    endfor
    return l:main_win
endfunction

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

    let l:main_win = netrw_ext#FindMainWindow()

    execute l:main_win . 'wincmd w'
    execute 'edit ' . fnameescape(l:dir . '/' . l:fname)
endfunction

" Open Terminal
function! netrw_ext#OpenTerm()
    let l:term_buf = get(term_list(), 0, -1)
    if l:term_buf == -1
        let l:main_win = netrw_ext#FindMainWindow()
        execute l:main_win . 'wincmd w'
        execute 'below term ++rows=10'
        let l:term_buf = get(term_list(), 0, -1)
    endif
    return l:term_buf
endfunction

function! netrw_ext#ToggleTerm()
    let l:term_buf = get(term_list(), 0, -1)
    if l:term_buf == -1
        let l:term_buf = netrw_ext#OpenTerm()
    else
        call term_sendkeys(l:term_buf, "exit\<CR>")
    endif
endfunction!

" Execute file in netrw
function! netrw_ext#ExecFileInNetrw()
    let l:file = netrw#Call('NetrwGetWord')
    let l:dir = get(b:, 'netrw_curdir', getcwd())
    let l:fullpath = fnamemodify(l:dir . '/' . l:file, ':p')
    let l:filetype = fnamemodify(l:file, ':e')

    if l:filetype ==? 'html'
        let l:winpath = trim(system('wslpath -w ' . shellescape(l:fullpath)))
        let l:winpath = tr(l:winpath, '\', '/')
        let l:cmd = 'explorer.exe file:///' . l:winpath
        let l:term_buf = netrw_ext#OpenTerm()
        call term_sendkeys(l:term_buf, l:cmd . "\<CR>")
    elseif l:filetype ==? 'c'
        let l:winpath = shellescape(l:fullpath)
        let l:fullname = fnamemodify(l:fullpath, ':r')
        let l:cmd = 'gcc ' . l:fullpath . ' -o ' . l:fullname . ' && ' . l:fullname
        let l:term_buf = netrw_ext#OpenTerm()
        call term_sendkeys(l:term_buf, l:cmd . "\<CR>")
    endif

endfunction

" Open Split Window From netrw
function! netrw_ext#OpenSplitWindow(direction)
    let l:dir = get(b:, 'netrw_curdir', getcwd())
    let l:filename = netrw#Call('NetrwGetWord')
    let l:main_win = netrw_ext#FindMainWindow()
    
    execute l:main_win . 'wincmd w'
    
    if a:direction ==# "v"
        execute 'vsp ' . fnameescape(l:dir) . '/' . fnameescape(l:filename)
    elseif a:direction ==# "s"
        execute 'sp ' . fnameescape(l:dir) . '/' . fnameescape(l:filename)
    endif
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

" Toggle Dot Files
function! netrw_ext#ToggleDotfiles() abort
    let l:hide_dots = '^\.\.\=/\=$,^\.[^.]'
    let l:only_dots = '^\.\.\=/\=$'

    if get(g:, 'netrw_list_hide', '') ==# l:hide_dots
        let g:netrw_list_hide = l:only_dots
    else
        let g:netrw_list_hide = l:hide_dots
    endif
    let g:netrw_hide = 1

    let l:cur_win = win_getid()
    let l:saved_g_chgwin = get(g:, 'netrw_chgwin', -1)

    for l:winnr in range(1, winnr('$'))
        if getwinvar(l:winnr, '&filetype') ==# 'netrw'
            " Use noautocmd so WinEnter doesn't re-set g:netrw_chgwin
            execute 'noautocmd ' . l:winnr . 'wincmd w'

            let l:saved_b_chgwin = get(b:, 'netrw_chgwin', -1)
            let g:netrw_chgwin = -1
            let b:netrw_chgwin = -1

            " Reload the netrw directory directly in this window
            call netrw#LocalBrowseCheck(b:netrw_curdir)
            let b:netrw_chgwin = l:saved_b_chgwin
        endif
    endfor
    let g:netrw_chgwin = l:saved_g_chgwin
    noautocmd call win_gotoid(l:cur_win)
endfunction

" Highlight Modified Files In Netrw
function! netrw_ext#HighlightModifiedInNetrw() abort
  " Only run if a netrw window is actually visible on screen
  for l:winnr in range(1, winnr('$'))
    if getwinvar(l:winnr, '&filetype') ==# 'netrw'
      call clearmatches(l:winnr)
      for l:buf in getbufinfo({'bufmodified': 1})
        if empty(l:buf.name) || getbufvar(l:buf.bufnr, '&filetype') ==# 'netrw'
          continue
        endif
        let l:fname = fnamemodify(l:buf.name, ':t')
        call matchadd('NetrwModified', '\V\<' . escape(l:fname, '\') . '\>', 10, -1, {'window': l:winnr})
      endfor
    endif
  endfor
endfunction
