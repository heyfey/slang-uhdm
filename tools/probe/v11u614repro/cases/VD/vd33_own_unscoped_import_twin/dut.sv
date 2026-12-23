package q;
endpackage
package p;
  import q::*;
  parameter int Q = 9;
  typedef int i_t;
  function void g(i_t k = Q); endfunction
endpackage
