package p;
  typedef bit [27:0] f_t;
  parameter f_t A = (1<<4);
endpackage
import p::A;
import p::f_t;
class C;
  int x;
endclass
module top; C c; endmodule
