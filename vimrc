filetype plugin indent on
syntax on

" SETTINGS "

" Misc
set nocompatible        " Disables Backwards Compatibility With Vi
set magic               " Allow Regex [ REQUIRED ]
set showcmd             " Display Incomplete Commands, Counts, & V mode selection sizes
set lazyredraw          " Prevent Redraw While Executing Macros
set ttimeoutlen=10      " Wait Time For Key Sequences [ Milliseconds ]
set history=100         " Command History

" Display
set number              " Line Numbers
set relativenumber      " Show Relative Line Number
set numberwidth=3       " Line Number Column Width
"set cursorline          " Highlight Selected Line
"set culopt=number       " How Selected Line is Highlighted [ number, line, screenline, both ]
set nowrap              " Prevent Text From Wrapping to New Line
set termguicolors       " Set Termgui Colors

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
set shortmess+=Ic
set omnifunc=syntaxcomplete#Complete

" Netrw Config
let g:netrw_banner = 0          " Remove top banner in explore
let g:netrw_browse_split = 4    " Open files in right window
let g:netrw_winsize = 15        " Set sidebar to 25% of screen
let g:netrw_liststyle = 3       " Use clean tree style

" TODO : Implement Folding

"set foldmethod=expr

" REMAPS "

" Toggle Explore Menu
nnoremap <C-a> :Lexplore<CR>

" Tab Completion
inoremap <expr> <tab> pumvisible() ? (complete_info()['selected'] == -1 ? "\<C-n>" : "\<C-y>") : "\<Tab>"

" AUTO COMMANDS "
augroup NativeSnippets
	autocmd!

    " Tree
    autocmd VimEnter,TabNew * Lexplore | wincmd p
    autocmd WinEnter * if winnr('$') == 1 && getbufvar(winbufnr(winnr()), "&filetype") == "netrw" | q | endif

    " Auto Complete
    autocmd InsertCharPre * call autoplete#AutoTabComplete()    
 
    " New File
    autocmd FileType netrw nnoremap <buffer> % :call NetrwCreateInMain()<CR>

    " Auto Close Brackets
    autocmd FileType * inoremap <buffer> { {}<left>
    autocmd FileType * inoremap <buffer> [ []<left>
    autocmd FileType * inoremap <buffer> ( ()<left>
    autocmd FileType * inoremap <buffer> < <><left>
    autocmd FileType * inoremap <buffer> " ""<left>
    autocmd FileType * inoremap <buffer> ' ''<left>
    autocmd FileType * inoremap <buffer> ` ``<left>
augroup END
