module top(input logic [7:0] a, output logic [31:0] q);
  logic arr [7:0];
  assign q = $left(arr);
endmodule
