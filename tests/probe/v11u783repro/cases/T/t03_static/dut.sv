package p;
  class c;
    int v;
    extern static function void s();
    function void keep(c x);
    endfunction
  endclass
  function void c::s();
    int k;
    k = 1;
  endfunction
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module hdl_top;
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
    c::s();
  end
endmodule
