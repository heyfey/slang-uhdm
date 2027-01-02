module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam B = A;
  localparam C = B;
  localparam [3:0] P = C;
  wire [P:0] w;
  assign y = w[0] & a;
endmodule
