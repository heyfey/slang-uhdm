module top(output real o);
  parameter real P = 2.0;
  localparam real F1 = (P);
  localparam real F2 = P + 0;
  localparam real F3 = P * 2.0;
  localparam real F4 = real'(P);
  localparam real F5 = -P;
  localparam real F6 = P * 1000;
  localparam real Q = P;
  localparam real F7 = Q;
  assign o = F1 + F2 + F3 + F4 + F5 + F6 + F7;
endmodule
