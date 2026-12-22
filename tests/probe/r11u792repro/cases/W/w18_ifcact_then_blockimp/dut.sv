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
interface bif(input logic w);
  logic clk;
endinterface
module top;
  bif B(.w(ww));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
