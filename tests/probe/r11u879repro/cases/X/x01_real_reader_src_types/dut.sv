module top(output real o);
  parameter real P = 2.0;
  parameter real P5 = 2.5;
  parameter real PZ = 0.000;
  parameter PU = 2.0;
  parameter integer PI = 3;
  parameter [7:0] PB = 8'd5;
  parameter PN = 7;
  localparam real Q1 = P;
  localparam real Q2 = P5;
  localparam real Q3 = PZ;
  localparam real Q4 = PU;
  localparam real Q5 = PI;
  localparam real Q6 = PB;
  localparam real Q7 = PN;
  assign o = Q1 + Q2 + Q3 + Q4 + Q5 + Q6 + Q7;
endmodule
