module top(input a, input [15:0] v, output y);
  parameter A = 2'b10;
  localparam [3:0] B = A;
  localparam [7:0] P = B;
  wire [31:0] w = P;
  assign y = w[0] & a;
endmodule
