module top(input logic [7:0] a, output logic [7:0] y);
`pragma protect begin
  `define SIMUL_ONLY 1
`pragma protect end
`ifdef SIMUL_ONLY
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
