package p;
  parameter int P = 5;
  typedef int i_t;
endpackage
module top;
  import p::*;
  function void g(i_t k = P); endfunction
endmodule
