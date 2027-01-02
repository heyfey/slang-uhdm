module top(input a, output y);
  parameter S = 3'd5;
  localparam [40:1] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
