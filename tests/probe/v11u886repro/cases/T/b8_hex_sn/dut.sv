module top(input a, input [15:0] v, output y);
  parameter S = "\x41BC";
  localparam bit [7:0] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
