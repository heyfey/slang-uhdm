// a bare-parameter override in each iteration of a generate loop
module top(input logic a);
  parameter P = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    foo #(.W(P)) u1(.x(a));
  end
endmodule
