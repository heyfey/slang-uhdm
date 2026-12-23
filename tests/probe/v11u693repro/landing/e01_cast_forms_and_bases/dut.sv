module leaf #(parameter int W = 3) (input logic [W-1:0] a, b, input logic s,
    output logic [W-1:0] o0, o1, o2, o3, output logic [2*W-1:0] o4);
  typedef enum logic [W-1:0] { A0 = 'd1, A1 = 'd2, A2 = 'd3 } q_e;
  typedef enum bit [1:0] { B0, B1, B2 } b_e;
  typedef enum { C0, C1 } c_e;
  q_e x, y;
  b_e bx;
  c_e cx;
  assign x = q_e'(a);
  assign y = s ? q_e'(a) : q_e'(b);
  assign bx = b_e'(a[1:0]);
  assign cx = c_e'(s);
  assign o0 = x;
  assign o1 = y;
  assign o2 = W'(bx);
  assign o3 = W'(cx);
  assign o4 = {q_e'(a), q_e'(b)};
endmodule
module top (input logic [3:0] a, b, input logic s,
    output logic [2:0] p0, p1, p2, p3, output logic [5:0] p4,
    output logic [3:0] r0, r1, r2, r3, output logic [7:0] r4,
    output logic [2:0] t0, t1, t2, t3, output logic [5:0] t4);
  leaf u0 (a[2:0], b[2:0], s, p0, p1, p2, p3, p4);
  leaf #(.W(4)) u1 (a, b, s, r0, r1, r2, r3, r4);
  leaf #(.W(3)) u2 (b[2:0], a[2:0], s, t0, t1, t2, t3, t4);
endmodule
