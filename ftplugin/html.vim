let g:html_indent_inctags = 'p'

function! AutoTagCompletion()
	let l:line = getline('.')
	let l:col  = col('.')

    let l:indent = matchstr(l:line, '^\s*')
	let l:tag = matchstr(l:line[:l:col-2], '\(\w\+\)$')
	
	if !empty(l:tag)
		let l:expanded = printf(">\n</%s>\<ESC>O\<c-f>", l:tag)
		return l:expanded
	else
		return ">"
	endif
endfunction

