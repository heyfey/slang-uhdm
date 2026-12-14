package pb;
  typedef enum logic [1:0] { DIS, PAR } u_t;
  typedef u_t [0:2][0:1] tab_t;
  typedef struct packed { tab_t U; } impl_t;
  localparam impl_t DEF = '{U: '{'{default: PAR}, '{default: DIS}, '{default: PAR}}};
  localparam impl_t ALT = '{U: '{'{default: DIS}, '{default: DIS}, '{default: PAR}}};
  function automatic logic [1:0] first(impl_t c);
    return c.U[0][0];
  endfunction
endpackage
module leaf #(parameter pb::impl_t K = pb::DEF) (input logic [1:0] i, input logic j, output logic [1:0] a, b, c, output logic [11:0] w);
  assign a = K.U[2][1];
  assign b = K.U[i][j];
  assign w = K.U;
  always_comb c = K.U[1][0];
endmodule
module sink (input logic [11:0] t, output logic [11:0] q);
  assign q = t;
endmodule
module gen import pb::*; (input logic [1:0] i, input logic j, output logic [11:0] q, output logic [1:0] r, f, output logic [3:0] row);
  localparam impl_t P = DEF;
  sink s (.t(P.U), .q(q));
  if (P.U[0][0] == PAR) begin : g
    assign r = P.U[0][1];
  end else begin : g
    assign r = 2'd0;
  end
  assign f = first(P);
  assign row = P.U[1];
endmodule
module only_imports import pb::*; (output logic o);
  localparam impl_t P = DEF;
  assign o = 1'b0;
endmodule
module top (input logic [1:0] i, input logic j, output logic [1:0] a [3], b [3], c [3], output logic [11:0] w [3], q, output logic [1:0] r, f, output logic [3:0] row, output logic o);
  leaf u0 (.i(i), .j(j), .a(a[0]), .b(b[0]), .c(c[0]), .w(w[0]));
  leaf u1 (.i(i), .j(j), .a(a[1]), .b(b[1]), .c(c[1]), .w(w[1]));
  leaf #(.K(pb::ALT)) u2 (.i(i), .j(j), .a(a[2]), .b(b[2]), .c(c[2]), .w(w[2]));
  gen g0 (.i(i), .j(j), .q(q), .r(r), .f(f), .row(row));
  only_imports n (.o(o));
endmodule
