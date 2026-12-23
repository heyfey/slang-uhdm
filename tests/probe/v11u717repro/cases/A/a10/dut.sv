package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W):0] t_t;
  function automatic logic f(logic [2:0] s);
    automatic t_t x = s;
    return x[0];
  endfunction
endpackage
module top (input logic [2:0] s, output logic b);
  assign b = p::f(s);
endmodule
