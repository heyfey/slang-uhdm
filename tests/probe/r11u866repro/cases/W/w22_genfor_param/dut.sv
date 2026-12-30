// a parameter actual in each iteration of a generate loop
module top(input logic a);
  parameter P = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    foo u1(.x(P + i));
  end
endmodule
