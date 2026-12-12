package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic [7:0] hdr; entry_t e; } named_t;
endpackage
module leaf #(parameter type T = logic [3:0]) (input T i, output T o);
  T s;
  assign s = i;
  assign o = s;
endmodule
module dut #(
  parameter type n_t = ap::named_t,
  parameter type u_t = union packed { logic [3:0] a; logic [3:0] b; },
  parameter type e_t = enum logic [1:0] { EA, EB, EC },
  parameter type nest_t = struct packed { logic [1:0] k; struct packed { logic p; logic q; } in; })
  (input logic [11:0] f, output logic [6:0] o, output logic [3:0] lo);
  localparam type loc_t = struct packed { logic [2:0] x; logic y; };
  n_t n;
  u_t u;
  e_t e;
  nest_t ns;
  loc_t l;
  nest_t rl_i, rl_o;
  assign u = f[3:0];
  assign e = EB;
  assign ns = f[3:0];
  assign l = f[3:0];
  assign rl_i = f[7:4];
  leaf #(.T(nest_t)) lf (.i(rl_i), .o(rl_o));
  leaf lf2 (.i(f[3:0]), .o(lo));
  assign o = {n.e.v, u.a[0], e == EB, ns.in.q, l.y, rl_o.in.p, rl_o.k[0]};
endmodule
module top(input logic [11:0] f, output logic [6:0] o0, output logic [3:0] l0,
           output logic [6:0] o1, output logic [3:0] l1);
  dut u0(.f(f), .o(o0), .lo(l0));
  typedef struct packed { logic [1:0] k; struct packed { logic p; logic q; } in; } ov_t;
  dut #(.nest_t(ov_t)) u1(.f(f), .o(o1), .lo(l1));
endmodule
