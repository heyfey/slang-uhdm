// § classCallNoFold850: a class static call as the whole right side is kept in the elaborated view
class C;
  static function int f(int x);
    return x + 1;
  endfunction
endclass
module top(input int i, output int a);
  assign a = C::f(3);
endmodule
