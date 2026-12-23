package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
module sub import pkg::*; (output attr_t o);
  assign o = A;
endmodule
module top (output pkg::attr_t o, o2, o3);
  sub u1 (.o);
  sub u2 (.o(o2));
  sub u3 (.o(o3));
endmodule
