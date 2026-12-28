`define MK(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm);
`define DEEPER (7)
  localparam int L = `DEEPER;
  assign arm = L;
endmodule
