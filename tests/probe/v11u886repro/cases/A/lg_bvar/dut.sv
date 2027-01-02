module top(input a, input [15:0] v, output y);
  parameter A = 2'b11;
  localparam logic [7:0] P = A;
  logic [P:0] r;
  assign y = r[0] & a;
endmodule
