module top(input logic [7:0] a, output logic [31:0] q);
  logic [7:0] arr;
  assign arr = a;
  assign q = $low(arr, 1);
endmodule
