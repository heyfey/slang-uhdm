package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  typedef struct packed { logic [1:0] phase; logic [3:0] en; } flat_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
  parameter flat_t F = '{ phase: 2'd1, en: 4'h6 };
endpackage
module foo import pkg::*; (input attr_t D);
endmodule
module top();
  import pkg::*;
  foo f(.D(A));
endmodule
