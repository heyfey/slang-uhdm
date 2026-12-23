package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef logic [2:0] v_t;
endpackage
module m #(parameter int N = 2,
           parameter type T = logic,
           parameter type A = struct packed { logic a; logic b; },
           parameter type S = pk::s_t,
           parameter type V = logic [1:0])
          (input T [N-1:0] pt, input A [N-1:0] pa, input S [N-1:0] ps, input V [N-1:0] pv, input A [1:0] pl, output logic o);
  typedef struct packed { logic x; T [1:0] f; A [N-1:0] g; S [1:0] h; V [N-1:0] k; } r_t;
  typedef union packed { T [3:0] ut; T [1:0][1:0] alt; } u_t;
  typedef struct packed { T [1:0][1:0] two; T one; } d_t;
  r_t v;
  u_t u;
  d_t d;
  T [N-1:0] lv;
  A [1:0] la;
  assign v = '0;
  assign u = '0;
  assign d = '0;
  assign lv = pt;
  assign la = pl;
  assign o = v.x ^ (^pt) ^ (^pa) ^ (^ps) ^ (^pv) ^ (^pl) ^ (^u.alt) ^ d.one ^ (^lv) ^ (^la);
endmodule
module dut (input logic [7:0] p, output logic o0, output logic o1, output logic o2);
  m u0 (.pt(p[1:0]), .pa(p[3:0]), .ps(p[3:0]), .pv(p[3:0]), .pl(p[3:0]), .o(o0));
  m #(.N(1)) u1 (.pt(p[0]), .pa(p[1:0]), .ps(p[1:0]), .pv(p[1:0]), .pl(p[3:0]), .o(o1));
  m #(.N(2), .T(pk::s_t), .V(pk::v_t)) u2 (.pt(p[3:0]), .pa(p[3:0]), .ps(p[3:0]), .pv(p[5:0]), .pl(p[3:0]), .o(o2));
endmodule
