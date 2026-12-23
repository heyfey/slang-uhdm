class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
class D extends R#(3);
  int x;
  function void g(); x = R#(3)::f(1); endfunction
endclass
module top(output int r);
  initial begin D d = new; d.g(); r = d.x; end
endmodule
