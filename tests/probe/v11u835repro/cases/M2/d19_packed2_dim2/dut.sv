module top(input logic [7:0] a, output logic [31:0] q);
  logic [3:0][7:0] arr;
  assign q = $right(arr, 2);
endmodule
