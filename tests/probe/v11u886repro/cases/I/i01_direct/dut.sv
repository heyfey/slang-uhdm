module top(input a, input [15:0] v, output y);
  localparam [3:0] P = 4'd1;
  foo u1(.x(v[P]), .y(y), .a(a));
endmodule
