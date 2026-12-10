function! ui#MinimalTabLine() abort
  let s = ''
  for i in range(tabpagenr('$'))
    let tab = i + 1
    let buflist = tabpagebuflist(tab)
    let winnr = tabpagewinnr(tab)
    let name = fnamemodify(bufname(buflist[winnr - 1]), ':t')
    let label = empty(name) ? '[No Name]' : name

    let s .= '%' . tab . 'T'
    let s .= (tab == tabpagenr() ? '%#TabLineSel#' : '%#TabLine#')
    let s .= ' ' . label . ' '
  endfor
  return s . '%#TabLineFill#%T'
endfunction
