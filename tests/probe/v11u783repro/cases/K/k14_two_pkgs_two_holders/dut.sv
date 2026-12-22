package p;
  int pv;
  parameter int PP = 3;
  typedef int td_t;
  typedef enum {E_A, E_B} e_t;
  function automatic int pf();
    return 1;
  endfunction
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
package p2;
  class c2;
    int v2;
    extern function void f2();
  endclass
  function void c2::f2();
    v2 = 1;
  endfunction
  int pv2;
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module mid_top;
  initial begin
    import p2::pv2;
    pv2 = 1;
  end
endmodule
module hvl_top;
  import p::*;
  import p2::*;
  c o;
  c2 o2;
  initial begin
    o = new;
    o.f();
    o2 = new;
    o2.f2();
  end
endmodule
