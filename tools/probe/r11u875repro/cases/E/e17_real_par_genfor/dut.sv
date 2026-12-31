module top();
  parameter real P = 2.5;
  for (genvar i = 0; i < 3; i++) begin : g
    real r = P;
  end
endmodule
