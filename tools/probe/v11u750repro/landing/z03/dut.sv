package rp;
  parameter int NEndpoints = 12;
  parameter int NOther = 3;
  parameter logic [3:0] Mask = 4'hA;
endpackage
module dev import rp::*; (output logic [3:0] q, output logic [3:0] r, output logic [3:0] s);
  localparam int NEndpoints = rp::NEndpoints;
  localparam int Other = rp::NOther;
  localparam int unsigned NE2 = rp::NEndpoints;
  localparam logic [3:0] Mask = rp::Mask;
  logic [NEndpoints-1:0] x;
  logic [NE2-1:0] y;
  assign x = '0;
  assign y = '0;
  assign q = x[3:0];
  assign r = Other[3:0];
  assign s = Mask;
endmodule
module plain (output logic [3:0] q);
  localparam int NEndpoints = rp::NEndpoints;
  assign q = NEndpoints[3:0];
endmodule
module top (output logic [3:0] q0, q1, q2, r0, r1, s0, s1);
  dev u0 (.q(q0), .r(r0), .s(s0));
  dev u1 (.q(q1), .r(r1), .s(s1));
  plain u2 (.q(q2));
endmodule
