package p;
  int pv;
  class c;
    int v;
    extern function void f();
  endclass
  function void c::f();
    v = 1;
  endfunction
endpackage
module hdl_top;
  import p::pv;
  initial pv = 2;
endmodule
module hvl_top;
  import p::*;
  c o;
  initial begin
    o = new;
    o.f();
  end
endmodule
