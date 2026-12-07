package p;
  class c;
    logic [2:0] q;
    extern function void f(input int a);
  endclass
  function void c::f;
    input int a;
    logic [2:0] e;
    e[0] = a[0];
    q = e;
  endfunction
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  c h;
  initial begin h = new(); h.f(d); o = h.q; end
endmodule
