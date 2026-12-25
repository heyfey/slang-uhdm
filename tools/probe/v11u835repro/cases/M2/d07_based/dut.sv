module top(input logic [7:0] a, output logic [31:0] q);
  logic [8'd7:0] arr;
  assign q = $left(arr);
endmodule
