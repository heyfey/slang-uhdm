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
interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module leaf(input x);
  sub s0(.a(x), .b(lw0));
  initial begin
    import q::qcfg;
    qcfg#(int)::set(4);
  end
  sub s1(.a(lw0), .b(lw1));
endmodule
module top;
  import q::qcfg;
  sub u0(.a(n0), .b(m0));
  leaf l0(.x(m0));
  if (1) begin : g
    sub u1(.a(gn1), .b(gm1));
    initial begin
      import p::cfg;
      cfg#(int)::set(1);
    end
    sub u2(.a(gn2), .b(gm2));
  end
  bif BUS();
  slave DUT(.bus(BUS));
  initial qcfg#(int)::set(2);
  sub u3(.a(n3), .b(m3));
endmodule
