package p;
  class k; endclass
  typedef k qt;
  qt pv;
  class c;
  endclass
endpackage
import p::*;
class s extends c;
endclass
module top;
  s h;
endmodule
