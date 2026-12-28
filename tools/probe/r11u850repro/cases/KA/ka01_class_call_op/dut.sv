// § classCallNoFold850 abstention (residue): golden keeps the operation over a class static call; ours folds it
class C;
  static function int f(int x);
    return x + 1;
  endfunction
endclass
module top(input int i, output int a);
  assign a = C::f(3) + 1;
endmodule
