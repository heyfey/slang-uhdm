// § classCallNoFold850: a package class's specialization as the whole right side
package p;
class C #(parameter int N = 1);
  static function int f(int x);
    return x + 1;
  endfunction
endclass
endpackage
module top(input int i, output int a);
  assign a = p::C#(3)::f(3);
endmodule
