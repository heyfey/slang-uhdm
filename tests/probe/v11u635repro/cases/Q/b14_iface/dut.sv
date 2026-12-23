package p;
typedef logic [3:0] t;
endpackage
interface ifc;
  typedef struct packed { p::t [3:0] m; } s_t;
  s_t s;
endinterface
module top(output logic [15:0] o);
  ifc i();
  assign o = i.s;
endmodule
