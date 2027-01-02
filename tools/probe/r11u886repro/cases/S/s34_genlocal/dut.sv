module top(input a, output y);
  parameter S = "ABC";
  if (1) begin : g
    localparam [40:1] SR = S;
    foo u1(.x(SR), .y(y), .a(a));
  end
endmodule
