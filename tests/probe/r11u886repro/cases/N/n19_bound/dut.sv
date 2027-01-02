module top(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  wire [P:0] w;
  assign y = w[0] & a;
endmodule
