class R #(parameter int W = 8);
  static function int f(int a); return a; endfunction
endclass
module top(output int r);
  logic [R#(1)::f(3):0] v;
  initial begin v = '1; r = v; end
endmodule
