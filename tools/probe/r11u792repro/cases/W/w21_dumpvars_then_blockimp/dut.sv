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
  initial $dumpvars(0, top);
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
