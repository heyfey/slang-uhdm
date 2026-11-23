class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
interface ifc;
  int v;
  initial v = R#(1)::f(2);
endinterface
module top(output int r);
  ifc i();
  assign r = i.v;
endmodule
