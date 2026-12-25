module top #(parameter N = 8) (input logic [7:0] a, output logic signed [31:0] q);
  logic [N-1:0] arr;
  assign arr = a;
  assign q = $high(arr);
endmodule
