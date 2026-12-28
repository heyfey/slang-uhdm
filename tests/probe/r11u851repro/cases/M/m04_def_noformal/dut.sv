`define MK \
  `define FIVE (5)
module top(output logic [3:0] arm);
`MK
  assign arm = `FIVE;
endmodule
