`define MK(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm);
  `MK(12)
  assign arm = `DEEPER;
endmodule
