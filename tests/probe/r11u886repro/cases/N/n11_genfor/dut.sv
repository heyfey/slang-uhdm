module top(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  for (genvar i = 0; i < 3; i++) begin : g
    foo u1(.x(P), .y(y), .a(a));
  end
endmodule
