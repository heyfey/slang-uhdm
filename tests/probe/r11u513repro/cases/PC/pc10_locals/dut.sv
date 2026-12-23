class C;
  localparam int K = 3;
  static function int f(int a);
    int t;
    t = a * 2;
    for (int i = 0; i < K; i++) t = t + i;
    return t + K;
  endfunction
endclass
module top(output int r);
  initial r = C::f(1);
endmodule
