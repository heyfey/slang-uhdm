package z;
  class k; endclass
  class rt;
    typedef k qt;
  endclass
endpackage
package p;
  import z::*;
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
