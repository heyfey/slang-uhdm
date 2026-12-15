package rp;
  parameter logic [3:0] Mask = 4'hA;
  parameter int NEndpoints = 12;
  parameter int NOther = 3;
endpackage
module dev import rp::*; (output logic [31:0] q);
  localparam logic [3:0] Mask = rp::Mask;
  assign q = Mask;
endmodule
module top (output logic [31:0] q0, q1, q2);
  dev u0 (.q(q0));
endmodule
