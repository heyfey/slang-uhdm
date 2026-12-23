package p;
  typedef struct packed { logic [7:0] instr; logic [7:0] mask; } row_t;
  parameter int unsigned Nb = 2;
  parameter row_t Tab [Nb] = '{'{instr: 8'h11, mask: 8'h22}, '{instr: 8'h33, mask: 8'h44}};
  parameter logic [7:0] Vec = 8'hA5;
  parameter row_t One = '{instr: 8'h55, mask: 8'h66};
  parameter int Lit = 7;
  parameter row_t [1:0] Pk2 = '{'{instr: 8'h01, mask: 8'h02}, '{instr: 8'h03, mask: 8'h04}};
endpackage
module sh import p::*; #(
  parameter int Nb = p::Nb,
  parameter row_t Tab [Nb] = p::Tab,
  parameter logic [7:0] Vec = p::Vec,
  parameter row_t One = p::One,
  parameter row_t [1:0] Pk2 = p::Pk2
) (output logic [7:0] o [7]);
  localparam int Lit = p::Lit + 1;
  assign o[0] = Tab[0].mask;
  assign o[1] = Tab[1].instr;
  assign o[2] = Vec;
  assign o[3] = One.mask;
  assign o[4] = Pk2[1].instr;
  assign o[5] = 8'(Lit);
  assign o[6] = 8'(Nb);
endmodule
module nosh import p::*; (output logic [7:0] o [3]);
  assign o[0] = Tab[0].mask;
  assign o[1] = Vec;
  assign o[2] = One.instr;
endmodule
module sh2 import p::*; #(parameter row_t Tab [2] = p::Tab) (output logic [7:0] o);
  assign o = Tab[1].mask;
endmodule
module top (output logic [7:0] a [7], b [7], c [7], output logic [7:0] d [3], output logic [7:0] e, f);
  sh u0 (.o(a));
  sh #(.Vec(8'h0F)) u1 (.o(b));
  sh #(.Tab('{'{instr: 8'hAA, mask: 8'hBB}, '{instr: 8'hCC, mask: 8'hDD}})) u2 (.o(c));
  nosh u3 (.o(d));
  sh2 u4 (.o(e));
  sh2 u5 (.o(f));
endmodule
