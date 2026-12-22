package p;
  int pv;
  class c;
    int v;
    extern function void f();
    function void keep(c x);
    endfunction
  endclass
  function void c::f();
    v = 1;
    keep(this);
  endfunction
endpackage
module hdl_top;
  import p::*;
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
