package p;
  typedef struct packed { int w; int n; } cfg_t;
  localparam cfg_t DEF = '{w: 8, n: 2};
  function automatic int gw(cfg_t c); return c.w; endfunction
endpackage
interface T import p::*; #(cfg_t CFG = DEF);
  typedef logic [gw(CFG)-1:0] v_t;
  typedef struct packed { v_t a; logic b; } s_t;
endinterface
interface I import p::*; #(cfg_t CFG = DEF) (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  T tt ();
  I u (tt);
  c c0 (.i(u), .y(y));
endmodule
