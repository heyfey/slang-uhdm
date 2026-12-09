package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [1:0] s, output logic [3:0] o);
  function automatic t_t f(input logic [1:0] n);
    if (n == 2'd0) f = 4'd1;
    else f = f(n - 2'd1) + 4'd1;
  endfunction
  assign o = f(s);
endmodule
