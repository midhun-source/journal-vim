"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"  My .vimrc – works for both Vim and Neovim on Windows
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" === Basic Settings ===
set nocompatible               " Be iMproved
filetype plugin indent on      " Enable filetype detection
syntax enable                  " Syntax highlighting

set number                     " Line numbers
set relativenumber             " Relative line numbers
set cursorline                 " Highlight current line
set showcmd                    " Show partial command
set wildmenu                   " Command-line completion
set lazyredraw                 " Faster macros

" === Indentation ===
set tabstop=4
set shiftwidth=4
set expandtab                  " Spaces instead of tabs
set smartindent

" === Search ===
set ignorecase
set smartcase
set incsearch
set hlsearch

" === Mouse & Clipboard ===
set mouse=a                    " Enable mouse in all modes
set clipboard=unnamedplus      " Use system clipboard (requires +clipboard)

" === Leader Key ===
let mapleader = " "

" === Key Remaps ===
nnoremap <Leader>w :w<CR>
nnoremap <Leader>q :q<CR>
nnoremap <Leader>x :x<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Clear search highlight
nnoremap <Leader>h :nohlsearch<CR>

" === Plugins (using vim-plug) ===
call plug#begin('~/AppData/Local/nvim/plugged')

Plug 'tpope/vim-sensible'          " Sensible defaults
Plug 'morhetz/gruvbox'             " Color scheme
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'neoclide/coc.nvim', {'branch': 'release'}  " LSP / autocomplete

call plug#end()

" === Color Scheme ===
colorscheme gruvbox
set background=dark

" === Coc.nvim quick setup ===
" Use <Tab> to trigger completion
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use K to show documentation
nnoremap <silent> K :call CocActionAsync('doHover')<CR>


"=== Naperwrimo ===
set nocompatible           " Vim defaults rather than vi ones. Keep at top.
filetype plugin indent on  " Enable filetype-specific settings.
syntax on                  " Enable syntax highlighting.
set backspace=2            " Make the backspace behave as most applications.
set autoindent             " Use current indent for new lines.
set display=lastline       " Show as much of the line as will fit.
set wildmenu               " Better tab completion in the commandline.
set wildmode=list:longest  " List all matches and complete to the longest match.
set showcmd                " Show (partial) command in bottom-right.
set expandtab              " Use spaces instead of tabs for indentation.
set smarttab               " Backspace removes 'shiftwidth' worth of spaces.
set number                 " Show line numbers.
set wrap                   " Wrap long lines.
set laststatus=2           " Always show the statusline.
set ruler                  " Show the ruler in the statusline.
set incsearch              " Jump to search match while typing.
set hlsearch               " Highlight the last used search pattern.
set ignorecase             " Searching with / is case-insensitive.
set smartcase              " Disable 'ignorecase' if the term contains upper-case.
set nrformats-=octal       " Remove octal support from 'nrformats'.
set tabstop=4              " Size of a Tab character.
set shiftwidth=0           " Use same value as 'tabstop'.
set softtabstop=-1         " Use same value as 'shiftwidth'.
set formatoptions+=ncroqlj " Control automatic formatting.
set linebreak 

" Store temporary files in ~/.vim/tmp
set viminfo+=n~/.vim/tmp/viminfo
set backupdir=$HOME/.vim/tmp/backup
set dir=$HOME/.vim/tmp/swap
set viewdir=$HOME/.vim/tmp/view
if !isdirectory(&backupdir) | call mkdir(&backupdir, 'p', 0700) | endif
if !isdirectory(&dir)       | call mkdir(&dir, 'p', 0700)       | endif
if !isdirectory(&viewdir)   | call mkdir(&viewdir, 'p', 0700)   | endif

" Persist undo history between Vim sessions.
if has('persistent_undo')
	set undodir=$HOME/.vim/tmp/undo
	if !isdirectory(&undodir) | call mkdir(&undodir, 'p', 0700) | endif
endif

" Load matchit.vim plugin.
" Only load if the user hasn't installed a newer version.
if !exists('g:loaded_matchit') && findfile('plugin/matchit.vim', &rtp) ==# ''
	runtime! macros/matchit.vim
endif 

" Go to the last cursor location when opening a file.
augroup jump
	autocmd BufReadPost *
		\  if line("'\"") > 1 && line("'\"") <= line("$") && &ft !~# 'commit'
			\| exe 'normal! g`"'
		\| endif
augroup end

" Clean trailing whitespace.
fun! s:trim_whitespace()
	let l:save = winsaveview()
	keeppatterns %s/\s\+$//e
	call winrestview(l:save)
endfun
command! TrimWhitespace call s:trim_whitespace()

" ... existing code ...
" ==========================================

function! OpenDailyJournal()
    " 1. Define directory and filename
    " We use forward slashes because they work on Windows in Vim and avoid escaping issues
    let l:journal_dir = 'C:/Users/browski/Journal/Daily'
    let l:today = strftime("%Y-%m-%d")
    let l:filepath = l:journal_dir . '/' . l:today . '.txt'

    " 2. Ensure the directory exists
    if !isdirectory(l:journal_dir)
        call mkdir(l:journal_dir, "p")
    endif

    " 3. Open the file
    execute 'edit ' . fnameescape(l:filepath)

    " 4. Apply template ONLY if the file is empty (new entry)
    if line('$') == 1 && getline(1) == ''
        " Set the first line to the Date
        call setline(1, "Date : " . l:today)

        " Add the Tags line immediately after
        call append(1, "Tags : ")

        " Add an empty line for spacing
        call append(2, "")

        " Add the separator at the very end of the document
        call append(line('$'), "---")

        " Position the cursor on the Tags line
        call cursor(2, 1)
        startinsert!
    else
        " If file already exists, just move to the end
        normal! G
    endif
endfunction

" Map .j in Normal mode to call the function
" <silent> prevents the command from echoing in the command line
nnoremap <silent> .j :call OpenDailyJournal()<CR>

" --- Template for Non-Journal Text Files ---

augroup GeneralTxtTemplate
    autocmd!
    " Trigger only on NEW .txt files
    autocmd BufNewFile *.txt call s:InsertGeneralTemplate()
augroup END

function! s:InsertGeneralTemplate()
    " 1. Get the absolute path of the file being opened
    let l:filepath = expand('%:p')

    " 2. Check if the path does NOT contain 'journal/daily'
    " (The !~ operator means "does not match regex")
    if l:filepath !~ 'Journal/Daily'
        
        " 3. Generate the date string
        let l:date = strftime("%Y-%m-%d")

        " 4. Insert the content
        call setline(1, "Date : " . l:date)
        call append(1, "Tags : ")
        call append(2, "---")

        " 5. Optional: Place cursor at the end of the 'Tags' line and enter Insert mode
        call cursor(2, 8) 
        startinsert! 
    endif
endfunction
