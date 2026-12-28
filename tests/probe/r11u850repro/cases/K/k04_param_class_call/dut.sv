// § classCallNoFold850: a parameterized class specialization
class C #(parameter int N = 1);
  static function int f(int x);
    return x + 1;
  endfunction
endclass
module top(input int i, output int a);
  assign a = C#(3)::f(3);
endmodule
