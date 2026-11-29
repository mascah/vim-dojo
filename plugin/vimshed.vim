if exists('g:loaded_vimshed')
  finish
endif
let g:loaded_vimshed = 1
" Practice starts from shed, which runs vimshed#Run().
command! -range -nargs=* ShedNote call vimshed#Note(<line1>, <line2>, <q-args>)
