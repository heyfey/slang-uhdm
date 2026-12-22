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
module top;
  import p::c;
  c o;
  initial begin
    o = new;
    o.f();
  end
endmodule
