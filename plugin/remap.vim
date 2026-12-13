let mapleader=' '

" Simple Remaps
nnoremap o o<ESC>
nnoremap O O<ESC>

" Auto Close Brackets
inoremap { {}<left>
inoremap [ []<left>
inoremap ( ()<left>
inoremap < <><left>
inoremap " ""<left>
inoremap ' ''<left>
inoremap ` ``<left>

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
nnoremap <silent> <C-a> :Lexplore \| :wincmd p \| :wincmd p<CR>
inoremap <silent> <C-a> :Lexplore \| :wincmd p \| :wincmd p<CR>
vnoremap <silent> <C-a> :Lexplore \| :wincmd p \| :wincmd p<CR>

" Cicle Through Pages [ <Leader> 1 - 9 ]
for n in range(1, 9)
    execute 'nnoremap <silent> <leader>' . n . ' ' . n . 'gt'
endfor
nnoremap <silent> <leader>0 :tablast<CR>

" Tab Completion
inoremap <silent> <expr> <tab> pumvisible() ? (complete_info()['selected'] == -1 ? "\<C-n>" : "\<C-y>") : "\<Tab>"
