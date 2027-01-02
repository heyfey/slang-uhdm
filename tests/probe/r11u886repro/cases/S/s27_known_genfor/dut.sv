module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  for (genvar i = 0; i < 3; i++) begin : g
    foo u1(.x(SR), .y(y), .a(a));
  end
endmodule
module foo(input [40:1] x, output y, input a);
endmodule
