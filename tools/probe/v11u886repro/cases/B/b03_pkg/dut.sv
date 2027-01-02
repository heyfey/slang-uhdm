package pk;
  parameter A = 1'b1;
endpackage
module top(input a, input [15:0] v, output y);
  localparam [3:0] P = pk::A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
