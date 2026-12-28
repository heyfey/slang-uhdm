`define INCEPTION(xyz) \
  `define DEEPER (xyz)
`define OUTER(v) `INCEPTION(v)
module top(output logic [3:0] arm);
`OUTER(7)
  assign arm = `DEEPER;
endmodule
