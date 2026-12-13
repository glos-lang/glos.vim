" Vim syntax file
" Language: Glos

if exists("b:current_syntax")
    finish
endif

syntax match glosOperator /[-+*/%<>=!~&|\$\^?]/
syntax match glosConstant "\<[0-9][0-9_]*\(\.[0-9][0-9_]*\)\?\(e-\?[0-9][0-9_]*\)\?\>"
syntax match glosConstant "\<0b[0-1_]\+\>"
syntax match glosConstant "\<0o[0-7_]\+\>"
syntax match glosConstant "\<0[xh][0-9a-fA-F_]\+\>"
syntax match glosDelimiter "[,;:]\|->"

syntax match glosKeyword "#\(if\|assert\|link\|embed\|import\|static\|thread\|private\|linkopt\|library\|reference\|location\|caller_location\|main\|platform\)\>"
syntax match glosShebang "\%1l^#!/.*"
syntax match glosComment "//.*"
syntax region glosNComment contains=glosNComment start="/\*" end="\*/" fold

syntax match glosHook "@\<[A-Za-z_]\w*\>"
syntax match glosField "\<[A-Za-z_]\w*\>" contained
syntax match glosString "\\.*"
syntax match glosOperator "\." skipwhite skipnl nextgroup=glosField,glosFunction
syntax match glosOperator "\.\."
syntax match glosOperator "\.\.\."
syntax match glosOperator ":\s*="
syntax match glosFunction "\<[A-Za-z_]\w*\s*("he=e-1

syntax match glosKeyword "\<operator\>" skipwhite skipnl nextgroup=glosOperatorEx
syntax match glosOperatorEx /\[.\{-}\]/ contained

syntax keyword glosType bool rune s8 s16 s32 s64 u8 u16 u32 u64 f32 f64 rawptr error string
syntax keyword glosKeyword map enum trait union struct range inline distinct if then else for case defer break continue return extern
syntax keyword glosConstant true false null this
syntax keyword glosOperator sizeof typeof offsetof

syntax match glosStringEscapeInvalid '\\.' contained
syntax match glosStringEscape /\\e\|\\n\|\\r\|\\t\|\\v\|\\f\|\\0\|\\"\|\\'\|\\\\\|\\{\|\\u\x\{4}\|\\U\x\{8}/ contained
syntax region glosBraces contains=TOP matchgroup=NONE start='{' end='}'
syntax region glosString contains=glosStringEscapeInvalid,glosStringEscape,glosStringInterpolation start='"' skip='\\\\\|\\"' end='"'
syntax region glosString contains=glosStringEscapeInvalid,glosStringEscape start="'" skip="\\\\\|\\'" end="'"
syntax region glosStringInterpolation contained contains=TOP matchgroup=glosStringEscape start='\\{' end='}'

highlight default link glosType Type
highlight default link glosHook Constant
highlight default link glosField Identifier
highlight default link glosString String
highlight default link glosShebang PreProc
highlight default link glosKeyword Keyword
highlight default link glosComment Comment
highlight default link glosNComment Comment
highlight default link glosConstant Number
highlight default link glosFunction Function
highlight default link glosOperator Operator
highlight default link glosOperatorEx Operator
highlight default link glosDelimiter Delimiter
highlight default link glosStringEscape SpecialChar
highlight default link glosStringEscapeInvalid Error

let b:current_syntax = "glos"
