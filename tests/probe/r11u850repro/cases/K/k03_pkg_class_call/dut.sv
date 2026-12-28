// § classCallNoFold850: a package class
package p;
class C;
  static function int f(int x);
    return x + 1;
  endfunction
endclass
endpackage
module top(input int i, output int a);
  assign a = p::C::f(3);
endmodule
