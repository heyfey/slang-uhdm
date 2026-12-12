package pk;
  typedef enum logic [1:0] {PA, PB} pe_t;
endpackage
interface typ ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef logic [3:0] vec_t;
  typedef struct packed { logic p; logic q; } in_t;
  typedef union packed { logic [1:0] x; logic [1:0] y; } un_t;
  typedef struct packed { pt_e k; vec_t f; in_t n; un_t u; pk::pe_t e; } f_t;
  typedef f_t h_t;
  typedef h_t hh_t;
  f_t x;
  h_t y;
endinterface
module des (typ types, input logic [11:0] d, output logic [2:0] o);
  typedef types.h_t h_t;
  typedef types.hh_t hh_t;
  typedef types.f_t f_t;
  h_t h;
  hh_t hh;
  f_t f;
  assign h = d;
  assign hh = h_t'(d);
  assign f = d;
  assign o = {h.k == 2'd1, hh.n.p, f.u.x[0]};
endmodule
module des2 (typ types, input logic [11:0] d, output logic o);
  typedef types.h_t my_t;
  my_t m;
  assign m = d;
  assign o = m.e == pk::PB;
endmodule
module top (input logic [11:0] d, output logic [2:0] o0, o1, output logic o2);
  typedef struct packed { logic a; } ms_t;
  typedef ms_t ma_t;
  ma_t mv;
  typ t0();
  typ t1();
  assign t0.x = d;
  assign t1.y = d;
  assign mv = d[0];
  des u0 (.types(t0), .d(d), .o(o0));
  des u1 (.types(t1), .d(~d), .o(o1));
  des2 u2 (.types(t0), .d(d), .o(o2));
endmodule
