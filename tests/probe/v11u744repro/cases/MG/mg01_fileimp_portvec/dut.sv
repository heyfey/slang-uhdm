package p;
  typedef logic [3:0] v_t;
  class d; endclass
  class c;
    extern function void f();
  endclass
  function void c::f();
    bit a[d];
    a.delete();
  endfunction
endpackage
import p::d;
module leaf (input p::v_t x, output logic y);
  import p::*;
  assign y = x[0];
endmodule
module top;
  import p::*;
  v_t w;
  logic y;
  leaf u (.x(w), .y(y));
endmodule
