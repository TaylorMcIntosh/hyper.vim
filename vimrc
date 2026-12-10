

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
set syntax              " Syntax Highlighting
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

" TODO : Implement Folding

"set foldmethod=expr

