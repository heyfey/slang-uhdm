module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  wire [31:0] w = P;
  assign y = w[0] & a;
endmodule
