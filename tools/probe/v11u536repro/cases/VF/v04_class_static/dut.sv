class C;
  static function int f(int x);
    localparam int K = 3;
    int y;
    y = x + K;
    return y;
  endfunction
endclass
module top(output int o);
  initial o = C::f(1);
endmodule
