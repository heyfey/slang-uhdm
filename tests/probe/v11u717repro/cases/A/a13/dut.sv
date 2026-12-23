package p;
  parameter int W = 8;
  localparam int LW = W * 2;
  typedef logic [$clog2(W)-1:0] t_t;
  function automatic logic f(t_t s);
    return s[0];
  endfunction
endpackage
module top (input logic [2:0] s, output logic b [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign b[i] = p::f(s);
  end
endmodule
