module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  parameter S = "ABC";
  localparam [40:1] SR = S;
  wire [3:0] q;
  foo u1(.x0(P), .x1(SR), .x2(a), .x3(v[3:0]), .x4(4'd3), .x5(q), .x6(v[2]), .x7(~a), .x8(P), .x9(y));
endmodule
