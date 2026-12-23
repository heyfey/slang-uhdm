typedef class der;
class bas #(type T = int);
  der #(T) d;
endclass
class der #(type T = int) extends bas #(T);
  T v;
endclass
module top;
  der #(int) x;
endmodule
