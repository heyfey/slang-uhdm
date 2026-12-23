package p;
  parameter int P = 5;
  typedef int i_t;
  function int h(int a); return a; endfunction
  function void g(i_t k = h(P)); endfunction
endpackage
