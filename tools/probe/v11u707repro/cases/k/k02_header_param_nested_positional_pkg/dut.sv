package pk;
  typedef struct packed { logic [2:0] x; logic [2:0] y; } in_t;
  typedef struct packed { in_t n; logic [5:0] w; logic [3:0] r; logic f; } s_t;
  parameter bit PA = 1'b1;
  parameter bit PB = 1'b0;
  parameter int PN = 5;
endpackage
module leaf import pk::*; #(
  parameter bit A = PA, parameter bit B = pk::PB,
  parameter s_t CFG = '{n: '{x: {A && B, A || B, PN >= 5}, y: {3{A || PB}}},
                        w: {{A && B, !B}, {PN < 2, PN <= 9}, 2'b01},
                        r: {A && B, A & B, A || B, A | B},
                        f: {A && !B}},
  parameter s_t POS = '{'{ {A, B, A && B}, 3'b101 }, {6{A || B}}, {A == B, A != B, 1'b1, !A}, A || B}
) (output s_t o, p);
  assign o = CFG;
  assign p = POS;
endmodule
module top (output pk::s_t o0, p0, o1, p1);
  leaf u0 (.o(o0), .p(p0));
  leaf #(.A(1'b0), .B(1'b1)) u1 (.o(o1), .p(p1));
endmodule
