" Maintainer:	Lucas2011 <shengjiongyuan@outlook.com>
" Last change:	2026 Jun 23

" When started as "evim", evim.vim will already have done these settings, bail
" out.
if v:progname =~? "evim"
    finish
endif

" When started as "gvim", give specific options.
if v:progname =~? "gvim"
    " Remove useless menus.
    set guioptions-=m
    set guioptions-=T

    " Use font
set guifont=Fira\ Mono\ Medium\ 12
endif

" Get the defaults that most users want.
source $VIMRUNTIME/defaults.vim

" encode in utf-8
set encoding=utf-8

" Personal adjustment
set number              " 显示行号
set relativenumber      " 显示相对行号
set incsearch           " 增量搜索
set nowrapscan          " 禁用循环搜索
set mouse=a             " 启用鼠标
set clipboard=unnamedplus " 默认使用系统剪贴板

" Indent Settings
set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4
set smartindent

" Use <Tab> and <S-Tab> to navigate the completion list
inoremap <expr> <CR> pumvisible() ? coc#pum#confirm() : "\<CR>"
inoremap <expr> <TAB> pumvisible() ? coc#pum#confirm() : "\<TAB>"

" Use <`-Esc>/<Esc-`> to escape terminal (and go to normal mode)
tnoremap `<Esc> <C-\><C-n>
tnoremap <Esc>` <C-\><C-n>

" Use <Ctrl-F> to format latex with latexindent-linux
autocmd FileType tex setlocal formatprg=latexindent-linux\ -m\ -l\ ~/.config/latexindent-linux/defaultSettings.yaml\ -
autocmd FileType tex setlocal equalprg=latexindent-linux\ -m\ -l\ ~/.config/latexindent-linux/defaultSettings.yaml\ -
noremap <C-F> gg=G

" Xelatex compile with :XLT, and auto compile after :w
augroup tex_auto_compile
    autocmd!
    " 保存后编译，并显示提示信息
    autocmd BufWritePost *.tex call TexAutoCompile()
augroup END

function! TexAutoCompile()
    " 只在普通文件缓冲区中执行
    if &buftype != '' || !filereadable(expand('%'))
        return
    endif
    
    echo "正在编译 LaTeX 文档..."
    call XeLaTeX() " 若需要用其他的编译方式，在这里更改
    redraw!
    echo "LaTeX 编译完成"
endfunction

command! -nargs=0 XLT call XeLaTeX()
command! -nargs=0 XBXX call XeBibXeXe()

func! XeLaTeX()
    exec "cd " . fnameescape(expand('%:p:h'))
    exec "w"
    exec "!xelatex -interaction=nonstopmode -synctex=1 " . shellescape(expand("%"))
endfunc

func! BibLaTeX()
    exec "cd " . fnameescape(expand('%:p:h'))
    exec "w"
    exec "!bibtex " . shellescape(expand("%"))
endfunc

func! XeBibXeXe()
    call XeLaTeX()
    call BibLaTeX()
    call XeLaTeX()
    call XeLaTeX()
endfunc
" Chinese input (ZFVimIM)
if executable('python3')
    if filereadable(expand('~/vimconfig/.local.vimrc'))
        source ~/vimconfig/.local.vimrc
    endif
    let g:ZFVimIM_symbolMap = {
                \   ' ' : [''],
                \   '`' : ['·'],
                \   '!' : ['！'],
                \   '$' : ['￥'],
                \   '^' : ['……'],
                \   '-' : [''],
                \   '_' : ['——'],
                \   '(' : ['（'],
                \   ')' : ['）'],
                \   '[' : ['【'],
                \   ']' : ['】'],
                \   '<' : ['《'],
                \   '>' : ['》'],
                \   '\' : ['、'],
                \   '/' : ['、'],
                \   ';' : ['；'],
                \   ':' : ['：'],
                \   ',' : ['，'],
                \   '.' : ['。'],
                \   '?' : ['？'],
                \   "'" : ['‘', '’'],
                \   '"' : ['“', '”'],
                \   '0' : [''],
                \   '1' : [''],
                \   '2' : [''],
                \   '3' : [''],
                \   '4' : [''],
                \   '5' : [''],
                \   '6' : [''],
                \   '7' : [''],
                \   '8' : [''],
                \   '9' : [''],
                \ }
endif
" Chinese word motion
let g:jieba_vim_keymap=1

call plug#begin('~/.vim/plugged')
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs' " 自动补全符号等
Plug 'ZSaberLv0/ZFVimIM'  "  Chinese input
Plug 'ZSaberLv0/ZFVimJob' " 可选, 用于提升词库加载性能
Plug 'ZSaberLv0/ZFVimGitUtil' " 可选, 如果你希望定期自动清理词库 push 历史
Plug 'Lucas2011wastaken/ZFVimIM_pinyin_base' " 你的词库
Plug 'ZSaberLv0/ZFVimIM_openapi' " 可选, 百度云输入法
Plug 'tpope/vim-surround' " 在v的两边添加符号
Plug 'morhetz/gruvbox' " 配色方案
Plug 'kkew3/jieba.vim', { 'tag': 'v1.0.5', 'do': './build.sh' } " 中文分词跳转
Plug 'tpope/vim-commentary' " Toggle comment
call plug#end()

" new colorscheme
set termguicolors
set background=dark
let g:gruvbox_italic=1
autocmd vimenter * ++nested colorscheme gruvbox
autocmd vimenter * hi Normal guibg=NONE ctermbg=NONE
autocmd vimenter * hi CocMenuSel guibg=#c37b40

if has("vms")
    set nobackup		" do not keep a backup file, use versions instead
else
    set backup		" keep a backup file (restore to previous version)
    if has('persistent_undo')
        set undofile	" keep an undo file (undo changes after closing)
    endif
endif

if &t_Co > 2 || has("gui_running")
    " Switch on highlighting the last used search pattern.
    set hlsearch
endif

" Put these in an autocmd group, so that we can delete them easily.
augroup vimrcEx
    au!

    " For all text files set 'textwidth' to 78 characters.
    autocmd FileType text setlocal textwidth=78
augroup END

" Add optional packages.
"
" The matchit plugin makes the % command work better, but it is not backwards
" compatible.
" The ! means the package won't be loaded right away but when plugins are
" loaded during initialization.
if has('syntax') && has('eval')
    packadd! matchit
endif

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"
