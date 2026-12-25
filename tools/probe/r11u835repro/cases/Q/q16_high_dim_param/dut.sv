module top #(parameter D = 2) (input logic [7:0] a, output logic signed [31:0] q);
  logic [1:0][3:0] arr;
  assign arr = a;
  assign q = $high(arr, D);
endmodule
