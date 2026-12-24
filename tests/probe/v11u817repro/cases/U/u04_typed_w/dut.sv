package p;
  typedef bit [27:0] f_t;
  parameter f_t A = (1<<4);
endpackage
import p::*;
class C;
  int x;
endclass
module top; C c; endmodule
