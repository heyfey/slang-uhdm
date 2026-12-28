`define INCEPTION(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm);
`INCEPTION(7)
  assign arm = 4'd1 + `DEEPER;
endmodule
