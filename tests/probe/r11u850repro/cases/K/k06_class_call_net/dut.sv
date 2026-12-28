// § classCallNoFold850 pair: a net actual is kept by both (equal before the law)
class C;
  static function int f(int x);
    return x + 1;
  endfunction
endclass
module top(input int i, output int a);
  assign a = C::f(i);
endmodule
