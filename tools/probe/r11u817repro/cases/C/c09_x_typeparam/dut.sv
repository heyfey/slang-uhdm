package p;
  parameter type K = int;
  parameter int L = 5;
endpackage
import p::K;
class C;
  int x;
endclass
module top; C c; endmodule
