package rp;
  parameter int NEndpoints = 12;
  parameter int NOther = 3;
  parameter logic [3:0] Mask = 4'hA;
endpackage
module dev import rp::*; (output logic [31:0] q);
  localparam logic [3:0] Mask = rp::Mask;
  localparam int NEndpoints = rp::NEndpoints;
  assign q = Mask + NEndpoints;
endmodule
module top (output logic [31:0] q0, q1, q2);
  dev u0 (.q(q0));
endmodule
