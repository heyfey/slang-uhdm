package pk;
  parameter int PP = 'b1;
endpackage
interface ifc #(parameter int IW = 'b1, parameter logic [3:0] IX = 'b01) ();
  logic [IW:0] s;
endinterface
module sub #(
  parameter int A = 'b1,
  parameter int B = 'b0,
  parameter int C = 'b01,
  parameter int D = 'sb1,
  parameter int E = 'sb0,
  parameter logic [7:0] F = 'b1,
  parameter byte G = 'b1,
  parameter integer H = 'b10,
  parameter int I = 'h1,
  parameter J = 'b1,
  parameter bit K = 'b1,
  parameter int unsigned L = 'b0001
) (output logic [7:0] o);
  localparam int LA = 'b1;
  localparam logic [15:0] LB = 'sb01;
  assign o = A + B + C + F + LA + LB[7:0];
endmodule
module top(output logic [7:0] x, output logic [7:0] y);
  ifc i0 ();
  ifc #(.IW(2)) i1 ();
  sub u0 (.o(x));
  sub #(.A('b1), .C(3)) u1 (.o(y));
endmodule
