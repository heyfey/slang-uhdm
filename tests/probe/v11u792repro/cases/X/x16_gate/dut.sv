package p;
  class c;
    int v;
    extern function void f();
  endclass
  function void c::f();
    v = 1;
  endfunction
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module top;
  and g0(o0, a0, b0);
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  or g1(o1, a1, b1);
endmodule
