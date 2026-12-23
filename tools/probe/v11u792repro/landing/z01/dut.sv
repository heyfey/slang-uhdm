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
module top;
  bif BUS();
  slave DUT(.bus(BUS));
  sub u0(.a(n0), .b(m0));
  initial begin : blk
    begin
      import p::cfg;
      cfg#(int)::set(1);
    end
  end
  sub u1(.a(n1), .b(m1));
  assign k1 = n1;
  always @(n1) begin
    import q::qcfg;
    qcfg#(int)::set(2);
  end
  sub u2(.a(n2), .b(m2));
  final begin
    import p::cfg;
    cfg#(int)::set(3);
  end
  assign k2 = m2;
endmodule
