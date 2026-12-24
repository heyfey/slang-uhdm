package p;
  typedef enum {E0, E1} e_t;
  parameter int L = 5;
endpackage
import p::E0;
class C;
  int x;
endclass
module top; C c; endmodule
