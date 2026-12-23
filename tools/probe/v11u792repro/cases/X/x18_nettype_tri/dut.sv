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
module sub(input a, output b);
endmodule
`default_nettype tri
module top;
  sub u0(.a(n0), .b(m0));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  sub u1(.a(n1), .b(m1));
endmodule
`default_nettype wire
