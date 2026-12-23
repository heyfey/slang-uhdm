package p;
  class c;
    int v;
    extern function void f();
  endclass
  function void c::f();
    v = 1;
  endfunction
endpackage
package q;
  import p::*;
  class d extends c;
    extern function void g();
  endclass
  function void d::g();
    v = 3;
  endfunction
endpackage
module hdl_top;
  import p::*;
  c o;
  initial o = new;
endmodule
module hvl_top;
  import q::*;
  d o;
  initial begin
    o = new;
    o.g();
  end
endmodule
