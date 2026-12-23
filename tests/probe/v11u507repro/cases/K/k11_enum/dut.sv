package p;
  typedef enum { A, B } e_t;
  function automatic int f;
    input int a;
    e_t e = B;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
