let g:error = 'Removed'
let g:normal = 'Normal'
let g:special = 'BoldItalic'
let g:select = 'SpecialKey'
let g:warning = 'Statement'

" Netrw
autocmd VimEnter,ColorScheme * execute 'highlight! link Conceal ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link netrwDir ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link netrwTreeBar ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link netrwClassify ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link NetrwModified ' . g:warning

autocmd BufEnter,WinEnter * if &filetype ==# 'netrw' | execute 'highlight! link CursorLine ' . g:select | endif
autocmd BufLeave,WinLeave * if &filetype ==# 'netrw' | execute 'highlight! link CursorLine ' . g:normal | endif

" Vertical Split
autocmd VimEnter,ColorScheme * execute 'highlight! link VertSplit ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link EndOfBuffer ' . g:normal

" Status Line
autocmd VimEnter,ColorScheme * execute 'highlight! link StatusLine ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link StatusLineNC ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link StatusLineTerm ' . g:special
autocmd VimEnter,ColorScheme * execute 'highlight! link StatusLineTermNC ' . g:normal

" Cursor Line
autocmd VimEnter,ColorScheme * execute 'highlight! link LineNr ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link CursorLine ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link CursorLineNr ' . g:select

" Tab Line
autocmd VimEnter,ColorScheme * execute 'highlight! link TabLineSel ' . g:select
autocmd VimEnter,ColorScheme * execute 'highlight! link TabLineFill ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link TabLine ' . g:normal

" Pmenu
autocmd VimEnter,ColorScheme * execute 'highlight! link Pmenu ' . g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link PmenuSbar ' g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link PmenuThumb ' g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link PmenuSel ' g:select

" Messages
autocmd VimEnter,ColorScheme * execute 'highlight! link WarningMsg ' g:warning
autocmd VimEnter,ColorScheme * execute 'highlight! link ErrorMsg ' g:error
autocmd VimEnter,ColorScheme * execute 'highlight! link Question ' g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link MoreMsg ' g:normal
autocmd VimEnter,ColorScheme * execute 'highlight! link ModeMsg ' g:normal
