package p;
typedef logic [3:0] t;
endpackage
package q;
class C;
  typedef struct packed { p::t [1:0] m; } s_t;
  s_t s;
endclass
endpackage
module top(output logic [7:0] o);
  q::C c;
  initial begin c = new; o = c.s; end
endmodule
