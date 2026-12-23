package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
endpackage
interface ifc import pkg::*; ();
  attr_t o;
  assign o = A;
endinterface
module top(output logic [5:0] o);
  ifc i();
  assign o = i.o;
endmodule
