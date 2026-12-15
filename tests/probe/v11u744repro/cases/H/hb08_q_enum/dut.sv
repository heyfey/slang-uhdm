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
  typedef enum {QA, QB} d;
endpackage
import q::d;
module top;
  import p::*;
endmodule

