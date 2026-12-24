package p;
  typedef logic [3:0] t_t;
  parameter int L = 5;
endpackage
import p::t_t;
class C;
  int x;
endclass
module top; C c; endmodule
