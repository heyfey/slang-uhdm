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
  int z;
endpackage
import p::d;
module m;
  import p::*;
endmodule
module top;
  for (genvar g = 0; g < 3; g++) begin : gb
    m u();
  end
endmodule

