package p;
  int pv;
  class c;
    int v;
    int w;
    extern function void f();
    function void inb();
      w = 2;
    endfunction
  endclass
  function void c::f();
    v = 1;
  endfunction
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
package q;
  import p::*;
  class d extends c;
    int z;
    extern function void g();
    extern task t();
  endclass
  function void d::g();
    v = 3;
    z = 4;
  endfunction
  task d::t();
    w = 5;
  endtask
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module mid_top;
  import q::d;
  d o;
  initial begin
    o = new;
    o.g();
  end
endmodule
module hvl_top;
  import q::*;
  import p::*;
  d o;
  initial begin
    o = new;
    o.t();
    o.f();
    o.inb();
    pv = 1;
  end
endmodule
