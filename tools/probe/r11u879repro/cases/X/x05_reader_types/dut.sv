module top(output real o);
  parameter real P = 2.0;
  parameter real P5 = 2.5;
  parameter real PI = 2;
  parameter realtime PT = 3.0;
  parameter shortreal PS = 1.5;
  localparam U1 = P;
  localparam U2 = P5;
  localparam integer I1 = P5;
  localparam [7:0] B1 = P;
  localparam int N1 = P5;
  localparam real R1 = PI;
  localparam real R2 = PT;
  localparam real R3 = PS;
  localparam realtime T1 = P;
  assign o = U1 + U2 + I1 + B1 + N1 + R1 + R2 + R3 + T1;
endmodule
