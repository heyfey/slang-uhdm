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
  sub ua[1:0](.a(na), .b(mb));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
