package p;
  typedef bit [7:0] f_t;
  parameter f_t ON = 8'h08;
  parameter f_t ALL = ON;
  parameter f_t DEF = ALL;
  parameter int N = 4;
  parameter int M = N;
  parameter K = M;
  parameter int S = N + 1;
  localparam f_t LP = DEF;
endpackage
import p::*;
module leaf #(parameter f_t Flags = DEF, parameter int Cnt = M) (output logic [7:0] o);
  assign o = Flags + Cnt + K + S + LP;
endmodule
module top (output logic [7:0] o, output logic [7:0] q);
  leaf u0 (.o(o));
  leaf #(.Flags(ALL), .Cnt(S)) u1 (.o(q));
endmodule
