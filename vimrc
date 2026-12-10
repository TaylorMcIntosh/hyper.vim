filetype plugin indent on
syntax on



" SETTINGS "

" Misc
set nocompatible        " Disables Backwards Compatibility With Vi
set magic               " Allow Regex [ REQUIRED ]
set lazyredraw          " Prevent Redraw While Executing Macros
set ttimeoutlen=10      " Wait Time For Key Sequences [ Milliseconds ]
set history=100         " Command History

" Display
set number              " Line Numbers
set relativenumber      " Show Relative Line Number
set numberwidth=3       " Line Number Column Width
set nowrap              " Prevent Text From Wrapping to New Line
set termguicolors       " Set Termgui Colors
set cursorline          " Cursor Line Highlighting
set cursorlineopt=number" Cursor Line Options
set scrolloff=8         " # Of Lines Between Cursor And Edge While Scrolling
set sidescrolloff=8     " Same As Above Though Horizontal

set fillchars+=eob:\    " Removes ~ on file lines
set showtabline=1       " Makes Tabs Look Better
set tabline=%!ui#MinimalTabLine()

" Status Bar
set fillchars+=vert:│   " Vertical Divder Character
set fillchars+=stl:─    " Horizontal Divider Character
set fillchars+=stlnc:─  " Horizontal Divider Character 
set laststatus=2        " Status Bar 
set statusline=[%{toupper(mode())}]%m%r\ %t\ 
set noshowcmd           " Do Not Show Typed Commands
set noshowmode          " Do Not Show Mode
set noruler             " Do Not Show Line
set shortmess+=FWIsc    " Do Not Show File Edit or Write

" Syntax Highlighting, Spelling
set hlsearch            " Highlight Last Search Pattern
set spelllang=en        " Spell Check
set spellsuggest=best,8 " Method & Amount of Spell Check Options

" Indents
set expandtab           " Convert Indents to Spaces
set tabstop=4           " Amount of Spaces per Indent
set softtabstop=4       " Tab and Backspace Treat 4 Spaces as Indent
set shiftwidth=4        " Indent by 4 When Using >> << or ==
set autoindent          " Copies Indent From Previous Line
set smartindent         " Basic C-like Auto Indentation

" Searching
set incsearch           " Incremental Search
set ignorecase          " Ignore Case When Searching
set smartcase           " Ignore Case Except For Uppercase
set nowrapscan          " Stops Search Options From Wrapping
set showmatch           " Brief Jump To Opening Bracket When Closing Bracket Is Typed
set matchtime=2         " Time Of Jump
set path+=**            " Fuzzy Finding

set wildmenu            " Visual Menu For Tab Completion
set wildoptions=pum     " Wildmenu -> To Vertical Menu
set wildignorecase      " Wildmenu -> Ignores Case
set wildignore=*/.git/* " Wildmenu -> Directories To Ignore
set wildcharm=<c-z>     " Wildmenu -> Regex To Allow Tab Completion In Mappings

" Compeltion UI
set completeopt+=menuone,noinsert,noselect
set completeopt-=preview
set pumheight=10
set omnifunc=syntaxcomplete#Complete

" TODO : Implement Folding

"set foldmethod=expr



" HIGHLIGHTING
highlight VertSplit cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
highlight StatusLine cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
highlight StatusLineNC cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
highlight StatusLineTerm cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE
highlight StatusLineTermNC cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE

" CONFIGURATION "

" Netrw Config
let g:netrw_banner = 0          " Remove top banner in explore
let g:netrw_winsize = -18       " Explore Menu Width
let g:netrw_liststyle = 3       " Use clean tree style
let g:netrw_list_hide = '\(^\|\s\s\)\zs\.\S\+,\.swp$,\.swo$'
let g:netrw_hide = 1



" REMAPS "

let mapleader=' '

" Cicle Through Pages [ <Leader> 1 - 9 ]
for n in range(1, 9)
    execute 'nnoremap <silent> <leader>' . n . ' ' . n . 'gt'
endfor
nnoremap <silent> <leader>0 :tablast<CR>

" Close Pages [ Ctrl + c ]
nnoremap <silent> <C-c> :tabc<CR>
inoremap <silent> <C-c> <ESC>:tabc<CR>
vnoremap <silent> <C-c> <ESC>:tabc<CR>

" Move Lines Up or Down [ Ctrl + Alt + ArrowKey ]
nnoremap <silent> <A-C-Down> :m .+1<CR>==
inoremap <silent> <A-C-Down> <esc>:m .+1<CR>==gi
vnoremap <silent> <A-C-Down> :m '>+1<CR>gv=gv
nnoremap <silent> <A-C-Up>   :m .-2<CR>==
inoremap <silent> <A-C-Up>   <esc>:m .-2<CR>==gi
vnoremap <silent> <A-C-Up>   :m '<-2<CR>gv=gv

" Save [ Ctrl + s ]
nnoremap <silent> <C-s> :w<CR>
inoremap <silent> <C-s> <esc>:w<CR>i
vnoremap <silent> <C-s> <esc>:w<CR>v

" Toggle Terminal [ Ctrl + t ]
nnoremap <silent> <C-t> :below term ++rows=10<CR>
tnoremap <silent> <C-t> exit<CR>

" Toggle Explore Menu [ Ctrl + a ]
nnoremap <silent> <C-a> :Lexplore<CR>
inoremap <silent> <C-a> :Lexplore<CR>
vnoremap <silent> <C-a> :Lexplore<CR>

" Tab Completion
inoremap <silent> <expr> <tab> pumvisible() ? (complete_info()['selected'] == -1 ? "\<C-n>" : "\<C-y>") : "\<Tab>"



" AUTO COMMANDS "

" Change Line Numbers To Be Quieter
autocmd VimEnter * highlight! link LineNr Normal
autocmd VimEnter * highlight! link CursorLineNr BoldItalic

" Change Pmenu To Be Quieter
autocmd VimEnter,ColorScheme * highlight! link Pmenu IncSearch
autocmd VimEnter,ColorScheme * highlight! link PmenuSel MatchParen
autocmd VimEnter,ColorScheme * highlight! link PmenuSbar IncSearch
autocmd VimEnter,ColorScheme * highlight! link PmenuThumb IncSearch

" Change Tabs To Be Quieter
autocmd VimEnter,ColorScheme * highlight TabLineSel  cterm=bold gui=bold ctermfg=255 ctermbg=NONE guifg=#ffffff guibg=NONE
autocmd VimEnter,ColorScheme * highlight TabLine     cterm=NONE gui=NONE ctermfg=242 ctermbg=NONE guifg=#666666 guibg=NONE
autocmd VimEnter,ColorScheme * highlight TabLineFill cterm=NONE gui=NONE ctermfg=NONE ctermbg=NONE guifg=NONE guibg=NONE

" Status Line
autocmd TerminalOpen * setlocal statusline=\ TERMINAL\ 
autocmd FileType netrw setlocal statusline=\ 
autocmd BufWritePost * redraw | echo "Saved: " . expand('%:t')

" Tree -> Open Left Pane On Enter & New Tab
autocmd VimEnter,TabNew * Lexplore | wincmd p
autocmd WinEnter * call timer_start(0, {-> netrw_ext#CloseNetrw()})

" Auto Tab Completion
autocmd InsertCharPre * call autoplete#AutoTabComplete()    
 
" New File -> Opens New File In Main Window
autocmd FileType netrw nnoremap <buffer> % :call netrw_ext#CreateFileInMain()<CR>
autocmd FileType netrw let g:netrw_chgwin = 2
autocmd BufLeave * if &filetype ==# 'netrw' | let g:netrw_chgwin = 2 | endif

" Auto Close Brackets
autocmd FileType * inoremap <buffer> { {}<left>
autocmd FileType * inoremap <buffer> [ []<left>
autocmd FileType * inoremap <buffer> ( ()<left>
autocmd FileType * inoremap <buffer> < <><left>
autocmd FileType * inoremap <buffer> " ""<left>
autocmd FileType * inoremap <buffer> ' ''<left>
autocmd FileType * inoremap <buffer> ` ``<left>
