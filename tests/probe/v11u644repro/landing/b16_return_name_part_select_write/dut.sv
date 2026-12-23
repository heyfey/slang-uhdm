package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [1:0] s, output logic [3:0] o);
  function automatic t_t f(input logic [1:0] a);
    f[1:0] = a;
    f[3:2] = ~a;
  endfunction
  assign o = f(s);
endmodule
