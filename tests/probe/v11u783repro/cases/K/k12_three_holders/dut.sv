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
module hdl_top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module mid_top;
  import p::c;
  c m;
endmodule
module hvl_top;
  import p::*;
  c o;
  initial begin
    o = new;
    o.f();
    pv = 1;
  end
endmodule
