module top(input a, input [15:0] v, output y);
  parameter A = 4'hA;
  localparam [7:0] P = A;
  wire [P:0] w;
  assign y = w[0] & a;
endmodule
