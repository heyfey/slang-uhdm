package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
module leaf import pkg::*; (input attr_t a, output attr_t y);
  assign y = A;
endmodule
module top import pkg::*; (input attr_t a, output attr_t y [3]);
  leaf u0(.a(a), .y(y[0]));
  leaf u1(.a(a), .y(y[1]));
  leaf u2(.a(a), .y(y[2]));
endmodule
