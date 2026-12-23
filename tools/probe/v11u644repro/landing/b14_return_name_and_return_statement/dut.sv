package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = 4'd1;
    if (a) return 4'd9;
  endfunction
  assign o = f(s);
endmodule
