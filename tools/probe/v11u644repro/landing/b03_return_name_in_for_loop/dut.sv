package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [3:0] s, output logic [3:0] o);
  function automatic t_t f(input logic [3:0] a);
    f = '0;
    for (int i = 0; i < 4; i++) f[i] = a[3 - i];
  endfunction
  assign o = f(s);
endmodule
