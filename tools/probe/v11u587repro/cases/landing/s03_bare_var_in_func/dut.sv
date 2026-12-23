package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
  function automatic logic f(input logic a);
    s_t t;
    t = '0;
    return a ^ t[0];
  endfunction
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
