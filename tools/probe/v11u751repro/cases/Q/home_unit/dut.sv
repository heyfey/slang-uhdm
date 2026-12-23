package p;
  class k; endclass
  class rt;
    typedef k qt;
  endclass
  rt::qt pv;
  class c;
  endclass
endpackage
import p::*;
class s extends c;
endclass
module top;
  s h;
endmodule
