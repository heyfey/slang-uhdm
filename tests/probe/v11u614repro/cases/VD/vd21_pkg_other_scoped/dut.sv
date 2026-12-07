package q;
  parameter int Q = 9;
endpackage
package p;
  typedef int i_t;
  function void g(i_t k = q::Q); endfunction
endpackage
