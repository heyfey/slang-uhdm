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
module top;
  if (1) begin : g
    sub u0(.a(gn0), .b(gm0));
  end
  sub u1(.a(n1), .b(m1));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  sub u2(.a(n2), .b(m2));
endmodule
