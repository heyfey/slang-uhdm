package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
  function automatic logic g(input p::s_t v);
    return v.a[0];
  endfunction
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0] ^ q::g('0);
endmodule
