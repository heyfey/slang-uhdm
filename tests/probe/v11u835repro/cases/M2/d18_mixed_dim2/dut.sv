module top(input logic [7:0] a, output logic [31:0] q);
  logic [7:0] arr [0:3];
  assign q = $left(arr, 2);
endmodule
