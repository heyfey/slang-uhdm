package q;
  parameter int Q = 9;
endpackage
package p;
  parameter int P = 5;
  typedef int i_t;
  function void g(i_t k = q::Q + P); endfunction
endpackage
