package p;
  class d; endclass
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    a.delete();
  endfunction
endpackage
package q;
  parameter int d = 1;
endpackage
import q::d;
module top;
  import p::*;
endmodule

