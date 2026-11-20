// r11u495 grid SV, cell sv06: the CLASS-PROPERTY axis — a class property
// `int a [D]` over a $unit parameter, a class parameter and a literal.
parameter D = 5;
class C #(parameter int W = 3);
  int a [D];
  int b [W];
  int c [4];
endclass
module sv06_class_prop (input logic clk);
  C #(2) h;
endmodule
