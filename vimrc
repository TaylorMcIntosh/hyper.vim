filetype plugin indent on
syntax on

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
set cursorlineopt=number " Cursor Line Options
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

" Netrw Config
let g:netrw_banner = 0          " Remove top banner in explore
let g:netrw_winsize = -18       " Explore Menu Width
let g:netrw_liststyle = 3       " Use clean tree style
let g:netrw_list_hide = '^\.\.\=/\=$,^\.[^.]'
let g:netrw_hide = 1

" Status Line
autocmd TerminalOpen * setlocal statusline=\ TERMINAL\ 
autocmd FileType netrw setlocal statusline=\ 
autocmd BufWritePost * redraw | echo "Saved: " . expand('%:t')

" Tree -> Open Left Pane On Enter & New Tab
autocmd VimEnter,TabNew * Lexplore | wincmd p
autocmd WinEnter * call timer_start(0, {-> netrw_ext#CloseNetrw()})
autocmd FileType netrw setlocal conceallevel=2 concealcursor=nvic
autocmd FileType netrw syntax match NetrwCustomBar /|/ containedin=netrwTreeBar conceal cchar=│

" New File -> Opens New File In Main Window
autocmd FileType netrw nnoremap <buffer> % :call netrw_ext#CreateFileInMain()<CR>
" TODO Add Function Where if in netrw, and on a file, hit s and it opens in a split from the main file TODO
autocmd FileType netrw nnoremap <buffer> <C-d> :call netrw_ext#ToggleDotfiles()<CR>
autocmd FileType netrw let g:netrw_chgwin = 2
autocmd BufLeave * if &filetype ==# 'netrw' | let g:netrw_chgwin = 2 | endif
