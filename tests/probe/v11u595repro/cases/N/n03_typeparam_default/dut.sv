interface class Ifc;
endclass
class Q #(type T = Ifc);
  T h;
endclass
module top;
  Q q;
endmodule
