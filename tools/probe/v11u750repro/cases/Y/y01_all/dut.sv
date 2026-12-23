package rp;
  parameter int NEndpoints = 12;
  parameter int NOther = 3;
  parameter logic [3:0] Mask = 4'hA;
endpackage
module dev import rp::*; (output logic [31:0] q);
  localparam int NEndpoints = rp::NEndpoints;
  localparam int Other = rp::NOther;
  localparam int unsigned NE2 = rp::NEndpoints;
  localparam logic [3:0] Mask = rp::Mask;
  assign q = NEndpoints + Other + NE2 + Mask;
endmodule
module plain (output logic [31:0] q);
  localparam int NEndpoints = rp::NEndpoints;
  assign q = NEndpoints;
endmodule
module top (output logic [31:0] q0, q1, q2);
  dev u0 (.q(q0));
  dev u1 (.q(q1));
  plain u2 (.q(q2));
endmodule
