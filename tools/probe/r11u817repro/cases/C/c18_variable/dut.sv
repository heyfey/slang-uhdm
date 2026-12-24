package p;
  int v;
  parameter int L = 5;
endpackage
import p::v;
class C;
  int x;
endclass
module top; C c; endmodule
