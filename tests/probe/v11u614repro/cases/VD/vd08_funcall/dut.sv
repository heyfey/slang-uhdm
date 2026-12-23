package p;
  typedef int i_t;
  function int h(); return 2; endfunction
  function void g(i_t k = h()); endfunction
endpackage
