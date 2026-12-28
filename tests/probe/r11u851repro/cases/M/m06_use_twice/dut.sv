`define INCEPTION(xyz) \
  `define DEEPER (xyz)
module top(output logic [3:0] arm, output logic [3:0] arm2);
`INCEPTION(7)
  assign arm = `DEEPER;
  assign arm2 = `DEEPER + 4'd1;
endmodule
