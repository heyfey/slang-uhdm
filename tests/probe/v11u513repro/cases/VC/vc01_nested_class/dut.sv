class O #(parameter int P = 3);
  static function int f(int a); return a + P; endfunction
  class I;
    static function int f(int a); return a * 2; endfunction
  endclass
endclass
module top(output int r);
  initial r = O#()::I::f(1);
endmodule
