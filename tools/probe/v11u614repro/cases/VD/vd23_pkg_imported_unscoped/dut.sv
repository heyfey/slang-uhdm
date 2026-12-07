package q;
  parameter int Q = 9;
endpackage
package p;
  import q::*;
  typedef int i_t;
  function void g(i_t k = Q); endfunction
endpackage
