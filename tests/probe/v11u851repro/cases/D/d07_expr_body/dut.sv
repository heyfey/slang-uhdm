`define MK(xyz) \
  `define DEEPER (xyz + 4'd1)
module top(output logic [3:0] arm);
`MK(7)
  assign arm = `DEEPER;
endmodule
