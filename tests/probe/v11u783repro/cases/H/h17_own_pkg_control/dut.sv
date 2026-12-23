package p;
  class c;
    int v;
    static int sv;
    function void m();
    endfunction
  endclass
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
  import p::*;
  d o;
  initial begin
    o = new;
    o.g();
  end
endmodule
