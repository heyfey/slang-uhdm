class C;
  static function int f(input int n);
    int t;
    t = n + 2;
    return t;
  endfunction
endclass
module top(output int y);
  assign y = C::f(3);
endmodule
