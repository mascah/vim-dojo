if exists('g:loaded_woodshed')
  finish
endif
let g:loaded_woodshed = 1
" Practice starts from shed, which runs woodshed#Run().
command! -range -nargs=* ShedNote call woodshed#Note(<line1>, <line2>, <q-args>)
