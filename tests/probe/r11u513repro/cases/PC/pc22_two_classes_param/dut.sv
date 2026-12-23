class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
  static function int g(int a); return f(a) + 1; endfunction
endclass
class S;
  localparam int K = 2;
  static function int f(int a); return a * K; endfunction
endclass
module top(output int r, output int q);
  initial begin
    r = R#(3)::g(1);
    q = S::f(R#(5)::f(2));
  end
endmodule
