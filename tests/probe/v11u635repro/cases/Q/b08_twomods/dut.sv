package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [3:0] m; } s_t;
endpackage
module m2(output logic [15:0] o);
  q::s_t s;
  assign o = s;
endmodule
module top(output logic [15:0] o, output logic [15:0] o2);
  q::s_t s;
  assign o = s;
  m2 u(.o(o2));
endmodule
