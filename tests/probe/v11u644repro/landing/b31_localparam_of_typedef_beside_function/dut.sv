package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  localparam t_t L = 4'd6;
  function automatic t_t f(input logic a);
    f = a ? L : 4'd0;
  endfunction
  assign o = f(s);
endmodule
