package p;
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
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module hdl_top;
  function void own();
  endfunction
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module hvl_top;
  import p::*;
  c o;
  initial begin
    o = new;
    o.f();
  end
endmodule
