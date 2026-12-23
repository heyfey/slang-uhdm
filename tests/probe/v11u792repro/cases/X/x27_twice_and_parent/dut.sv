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
package q;
  class d;
    int u;
    extern function void h();
  endclass
  function void d::h();
    u = 1;
  endfunction
  class qcfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module sub(input a, output b);
endmodule
module leaf;
  sub s0(.a(la), .b(lb));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module top;
  sub u0(.a(n0), .b(m0));
  leaf l0();
  leaf l1();
  initial begin
    import q::qcfg;
    qcfg#(int)::set(2);
  end
  sub u1(.a(n1), .b(m1));
endmodule
