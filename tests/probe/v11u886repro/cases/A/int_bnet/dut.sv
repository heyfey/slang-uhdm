module top(input a, input [15:0] v, output y);
  parameter A = 3'd5;
  localparam int P = A;
  wire [P:0] w;
  assign y = w[0] & a;
endmodule
