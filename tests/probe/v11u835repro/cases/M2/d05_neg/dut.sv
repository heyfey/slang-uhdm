module top(input logic [7:0] a, output logic [31:0] q);
  logic [3:-2] arr;
  assign q = $left(arr);
endmodule
