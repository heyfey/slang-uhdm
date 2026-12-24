package wp;
  parameter int unsigned D = 128;
  parameter int unsigned E = 64;
  parameter int unsigned F = 65;
  parameter logic [D-1:0] Poly = D'(1'b1) << 7 | D'(1'b1) << 2 | D'(1'b1) << 1 | D'(1'b1);
  parameter logic [E-1:0] P64 = E'(1'b1) << 7;
  parameter logic [F-1:0] P65 = F'(1'b1) << 7;
  parameter logic [D-1:0] Sum = D'(1'b1) + D'(2'd2);
  parameter logic [127:0] Wr = 128'(1'b1) << 7;
endpackage
module sub #(parameter int unsigned W = 128) (output logic [W-1:0] o);
  import wp::*;
  localparam logic [W-1:0] L = W'(1'b1) << 3;
  localparam logic [D-1:0] M = D'(1'b1) << 9;
  assign o = L;
endmodule
module top(output logic [127:0] a, output logic [99:0] b, output logic [31:0] c);
  sub u0 (.o(a));
  sub #(.W(100)) u1 (.o(b));
  sub #(.W(32)) u2 (.o(c));
endmodule
