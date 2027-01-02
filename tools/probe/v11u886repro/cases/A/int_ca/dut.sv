module top(input a, input [15:0] v, output y);
  parameter A = 3'd5;
  localparam int P = A;
  wire [31:0] w = P;
  assign y = w[0] & a;
endmodule
