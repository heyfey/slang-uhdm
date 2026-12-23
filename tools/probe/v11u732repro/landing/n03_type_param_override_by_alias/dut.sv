package pr;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  typedef enum logic [1:0] { E0, E1 } e_t;
  typedef union packed { logic [15:0] w; logic [1:0][7:0] h; } u_t;
  typedef logic [11:0] v_t;
endpackage
module leaf #(parameter type T = logic) (input T d, output logic [15:0] q);
  assign q = 16'(d);
endmodule
module leafarr #(parameter type T = logic, parameter int unsigned N = 2) (input T [N-1:0] d, output logic [31:0] q);
  assign q = 32'(d);
endmodule
module leafdef #(parameter type T = pr::s_t) (input T d, output logic [15:0] q);
  assign q = 16'(d);
endmodule
module dut (input logic [15:0] x, output logic [15:0] q [9], output logic [31:0] r);
  typedef pr::s_t sa_t;
  typedef pr::e_t ea_t;
  typedef pr::u_t ua_t;
  typedef pr::v_t va_t;
  typedef struct packed { logic [3:0] m; logic [11:0] n; } own_t;
  typedef own_t owna_t;
  sa_t s;
  ea_t e;
  ua_t u;
  va_t v;
  owna_t o;
  assign s = x;
  assign e = ea_t'(x[1:0]);
  assign u = x;
  assign v = x[11:0];
  assign o = x;
  leaf #(.T(sa_t)) l0 (.d(s), .q(q[0]));
  leaf #(.T(sa_t)) l1 (.d(s), .q(q[1]));
  leaf #(.T(pr::s_t)) l2 (.d(s), .q(q[2]));
  leaf #(.T(ea_t)) l3 (.d(e), .q(q[3]));
  leaf #(.T(ua_t)) l4 (.d(u), .q(q[4]));
  leaf #(.T(va_t)) l5 (.d(v), .q(q[5]));
  leaf #(.T(owna_t)) l6 (.d(o), .q(q[6]));
  leafdef #(.T(sa_t)) l7 (.d(s), .q(q[7]));
  leafdef l8 (.d(s), .q(q[8]));
  leafarr #(.T(sa_t), .N(2)) l9 (.d({s, s}), .q(r));
endmodule
