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
interface hold;
  assign k0 = 1'b1;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  assign k1 = 1'b0;
endinterface
module top;
  hold h();
endmodule
