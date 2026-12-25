module top(input logic [7:0] a, output logic signed [31:0] q);
  logic [3:10] arr;
  assign arr = a;
  assign q = $high(arr);
endmodule
