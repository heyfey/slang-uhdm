module top(input logic [31:0] a, output logic signed [31:0] q);
  logic [31:0] arr [15:0];
  assign arr[3] = a;
  assign q = $right(arr, 2);
endmodule
