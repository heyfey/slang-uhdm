package p;
class C;
  typedef logic [3:0] t;
  typedef struct packed { t a; logic b; } s_t;
  s_t s;
endclass
endpackage
module top(output logic [4:0] o);
  p::C c;
  initial begin c = new; o = c.s; end
endmodule
