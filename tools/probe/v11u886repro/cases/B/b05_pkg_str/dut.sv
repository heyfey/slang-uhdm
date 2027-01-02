package pk;
  parameter S = "ABC";
endpackage
module top(input a, input [15:0] v, output y);
  localparam [40:1] SR = pk::S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
