package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; #(parameter t_t K = 4'd3) (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = a ? K : 4'd0;
  endfunction
  assign o = f(s);
endmodule
