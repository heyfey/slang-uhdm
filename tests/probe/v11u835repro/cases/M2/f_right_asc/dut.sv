module top(input logic [7:0] a, output logic [31:0] q);
  logic [0:7] arr;
  assign arr = a;
  assign q = $right(arr);
endmodule
