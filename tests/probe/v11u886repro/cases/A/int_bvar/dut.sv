module top(input a, input [15:0] v, output y);
  parameter A = 3'd5;
  localparam int P = A;
  logic [P:0] r;
  assign y = r[0] & a;
endmodule
