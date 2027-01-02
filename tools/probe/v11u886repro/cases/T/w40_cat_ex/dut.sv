module top(input a, input [15:0] v, output y);
  parameter S = {"AB", "C"};
  localparam [40:1] SR = S;
  foo u1(.x({SR, 8'h0}), .y(y), .a(a));
endmodule
