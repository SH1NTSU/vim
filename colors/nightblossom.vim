" ==============================================================================
" Nightblossom Color Scheme for Vim
" ==============================================================================
" A custom color scheme with enhanced syntax highlighting
" ==============================================================================

set background=dark
highlight clear

if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "nightblossom"

" ==============================================================================
" BASE COLORS
" ==============================================================================
highlight Normal       ctermfg=252 ctermbg=235 cterm=NONE
highlight Comment      ctermfg=242 ctermbg=NONE cterm=italic

" ==============================================================================
" SYNTAX HIGHLIGHTING - DISTINCT COLORS FOR DIFFERENT ELEMENTS
" ==============================================================================
" Functions and methods
highlight Function     ctermfg=213 ctermbg=NONE cterm=bold
highlight Identifier   ctermfg=213 ctermbg=NONE cterm=NONE

" Types and classes
highlight Type         ctermfg=117 ctermbg=NONE cterm=bold
highlight StorageClass ctermfg=117 ctermbg=NONE cterm=NONE
highlight Structure    ctermfg=117 ctermbg=NONE cterm=NONE

" Keywords and control flow
highlight Statement    ctermfg=204 ctermbg=NONE cterm=bold
highlight Conditional  ctermfg=204 ctermbg=NONE cterm=bold
highlight Repeat       ctermfg=204 ctermbg=NONE cterm=bold
highlight Operator     ctermfg=204 ctermbg=NONE cterm=NONE
highlight Keyword      ctermfg=204 ctermbg=NONE cterm=bold

" Constants and literals
highlight Constant     ctermfg=215 ctermbg=NONE cterm=NONE
highlight Number       ctermfg=215 ctermbg=NONE cterm=NONE
highlight Float        ctermfg=215 ctermbg=NONE cterm=NONE
highlight Boolean      ctermfg=215 ctermbg=NONE cterm=bold
highlight Character    ctermfg=215 ctermbg=NONE cterm=NONE
highlight String       ctermfg=150 ctermbg=NONE cterm=NONE

" Preprocessor and special
highlight PreProc      ctermfg=183 ctermbg=NONE cterm=NONE
highlight Include      ctermfg=183 ctermbg=NONE cterm=NONE
highlight Define       ctermfg=183 ctermbg=NONE cterm=NONE
highlight Macro        ctermfg=183 ctermbg=NONE cterm=NONE
highlight PreCondit    ctermfg=183 ctermbg=NONE cterm=NONE

" Special characters
highlight Special      ctermfg=174 ctermbg=NONE cterm=NONE
highlight SpecialChar  ctermfg=174 ctermbg=NONE cterm=NONE
highlight Tag          ctermfg=174 ctermbg=NONE cterm=NONE
highlight Delimiter    ctermfg=174 ctermbg=NONE cterm=NONE
highlight SpecialComment ctermfg=174 ctermbg=NONE cterm=NONE
highlight Debug        ctermfg=174 ctermbg=NONE cterm=NONE

" ==============================================================================
" UI ELEMENTS
" ==============================================================================
highlight Cursor       ctermfg=235 ctermbg=252 cterm=NONE
highlight CursorLine   ctermfg=NONE ctermbg=236 cterm=NONE
highlight CursorColumn ctermfg=NONE ctermbg=236 cterm=NONE
highlight ColorColumn  ctermfg=NONE ctermbg=236 cterm=NONE

highlight LineNr       ctermfg=239 ctermbg=234 cterm=NONE
highlight CursorLineNr ctermfg=213 ctermbg=236 cterm=bold

highlight VertSplit    ctermfg=238 ctermbg=238 cterm=NONE
highlight StatusLine   ctermfg=252 ctermbg=238 cterm=bold
highlight StatusLineNC ctermfg=244 ctermbg=238 cterm=NONE

highlight Pmenu        ctermfg=252 ctermbg=238 cterm=NONE
highlight PmenuSel     ctermfg=235 ctermbg=213 cterm=bold
highlight PmenuSbar    ctermfg=NONE ctermbg=238 cterm=NONE
highlight PmenuThumb   ctermfg=NONE ctermbg=244 cterm=NONE

highlight TabLine      ctermfg=244 ctermbg=238 cterm=NONE
highlight TabLineSel   ctermfg=252 ctermbg=235 cterm=bold
highlight TabLineFill  ctermfg=244 ctermbg=238 cterm=NONE

" ==============================================================================
" SEARCH AND SELECTION
" ==============================================================================
highlight Search       ctermfg=235 ctermbg=215 cterm=bold
highlight IncSearch    ctermfg=235 ctermbg=150 cterm=bold
highlight Visual       ctermfg=NONE ctermbg=238 cterm=NONE
highlight MatchParen   ctermfg=213 ctermbg=238 cterm=bold

" ==============================================================================
" ERROR AND WARNING
" ==============================================================================
highlight Error        ctermfg=204 ctermbg=235 cterm=bold
highlight ErrorMsg     ctermfg=204 ctermbg=235 cterm=bold
highlight WarningMsg   ctermfg=215 ctermbg=235 cterm=bold
highlight Todo         ctermfg=183 ctermbg=235 cterm=bold

" ==============================================================================
" DIFF
" ==============================================================================
highlight DiffAdd      ctermfg=150 ctermbg=235 cterm=NONE
highlight DiffChange   ctermfg=215 ctermbg=235 cterm=NONE
highlight DiffDelete   ctermfg=204 ctermbg=235 cterm=NONE
highlight DiffText     ctermfg=213 ctermbg=235 cterm=bold

" ==============================================================================
" SPELLING
" ==============================================================================
highlight SpellBad     ctermfg=204 ctermbg=235 cterm=underline
highlight SpellCap     ctermfg=117 ctermbg=235 cterm=underline
highlight SpellRare    ctermfg=183 ctermbg=235 cterm=underline
highlight SpellLocal   ctermfg=150 ctermbg=235 cterm=underline

" ==============================================================================
" FOLDING
" ==============================================================================
highlight Folded       ctermfg=242 ctermbg=234 cterm=NONE
highlight FoldColumn   ctermfg=242 ctermbg=234 cterm=NONE

" ==============================================================================
" SPECIAL CASES FOR SPECIFIC LANGUAGES
" ==============================================================================
" Python specific
highlight pythonFunction ctermfg=213 ctermbg=NONE cterm=bold
highlight pythonClass    ctermfg=117 ctermbg=NONE cterm=bold
highlight pythonImport   ctermfg=183 ctermbg=NONE cterm=NONE

" JavaScript/TypeScript specific
highlight jsFunction     ctermfg=213 ctermbg=NONE cterm=bold
highlight jsClass        ctermfg=117 ctermbg=NONE cterm=bold
highlight jsImport       ctermfg=183 ctermbg=NONE cterm=NONE
highlight jsExport       ctermfg=183 ctermbg=NONE cterm=NONE

" Go specific
highlight goFunction     ctermfg=213 ctermbg=NONE cterm=bold
highlight goType         ctermfg=117 ctermbg=NONE cterm=bold
highlight goPackage      ctermfg=183 ctermbg=NONE cterm=NONE

" Rust specific
highlight rustFunction   ctermfg=213 ctermbg=NONE cterm=bold
highlight rustStructure  ctermfg=117 ctermbg=NONE cterm=bold
highlight rustModPath    ctermfg=183 ctermbg=NONE cterm=NONE

" ==============================================================================
" COC.NVIM SUPPORT
" ==============================================================================
highlight CocErrorSign    ctermfg=204 ctermbg=235
highlight CocWarningSign  ctermfg=215 ctermbg=235
highlight CocInfoSign     ctermfg=117 ctermbg=235
highlight CocHintSign     ctermfg=150 ctermbg=235

highlight CocErrorHighlight   ctermfg=204 ctermbg=NONE cterm=underline
highlight CocWarningHighlight ctermfg=215 ctermbg=NONE cterm=underline
highlight CocInfoHighlight    ctermfg=117 ctermbg=NONE cterm=underline
highlight CocHintHighlight    ctermfg=150 ctermbg=NONE cterm=underline

" ==============================================================================
" LINKING TO STANDARD HIGHLIGHT GROUPS
" ==============================================================================
highlight! link SpecialKey    Comment
highlight! link NonText       Comment
highlight! link Directory     Type
highlight! link MoreMsg       Statement
highlight! link Question      Statement
highlight! link Title         Special
highlight! link WildMenu      PmenuSel
highlight! link SignColumn    LineNr
highlight! link ModeMsg       Statement
highlight! link CursorIM      Cursor
highlight! link VisualNOS     Visual
highlight! link Underlined    Special
highlight! link Ignore        Comment
highlight! link qfLineNr      LineNr

" ==============================================================================
" CUSTOM HIGHLIGHTING FOR BETTER VISIBILITY
" ==============================================================================
" Make sure all syntax elements are distinct
if !exists("g:nightblossom_disable_enhancements")
  " Force distinct colors for different syntax groups
  augroup NightblossomColors
    autocmd!
    autocmd BufEnter * :silent! syntax match CustomFunction /\<\h\w*\s*(\@=/ containedin=ALL
    autocmd BufEnter * :silent! highlight CustomFunction ctermfg=213 cterm=bold
  augroup END
endif
