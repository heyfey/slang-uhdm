module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  if (1) begin : g
    foo u1(.x(SR), .y(y), .a(a));
  end
endmodule
