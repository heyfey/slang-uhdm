package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic t_t f(logic [2:0] s);
    return s;
  endfunction
endpackage
module top (input logic [2:0] s, output logic [2:0] b);
  assign b = p::f(s);
endmodule
