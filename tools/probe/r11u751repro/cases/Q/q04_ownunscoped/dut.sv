package p;
  class k; endclass
  class b0;
    typedef k bt;
  endclass
  class c extends b0;
    typedef k qt;
    extern function new();
  endclass
  function c::new();
    qt l_own;
    bt l_inh;
    c::qt l_selfscoped;
    k l_arr[$];
    b0::bt l_scoped_arr[4];
  endfunction
endpackage
module top;
  import p::*;
  class s extends c;
  endclass
  s h;
endmodule
