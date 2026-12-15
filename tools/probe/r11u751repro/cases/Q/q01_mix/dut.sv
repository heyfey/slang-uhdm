package p;
  class q #(type T=int); endclass
  class k; endclass
  typedef q#(int) pqt;
  class rt;
    typedef k qt;
    typedef int it;
    typedef q#(k) pt;
  endclass
  rt::qt pv_scoped;
  rt::it pv_scoped_int;
  class c;
    extern function new();
  endclass
  function c::new();
    rt::qt l_scoped;
    rt::it l_scoped_int;
    rt::pt l_scoped_spec;
    k l_plain;
    pqt l_pkgtd;
    int l_int;
  endfunction
endpackage
module top;
  import p::*;
  class s extends c;
  endclass
  s h;
endmodule
