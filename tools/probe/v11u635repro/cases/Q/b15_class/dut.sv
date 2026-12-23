package p;
typedef logic [3:0] t;
endpackage
class C;
  typedef struct packed { p::t [1:0] m; } s_t;
  s_t s;
endclass
module top(output logic [7:0] o);
  C c;
  initial begin c = new; o = c.s; end
endmodule
