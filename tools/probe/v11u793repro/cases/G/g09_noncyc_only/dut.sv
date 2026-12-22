class pl #(type T = int);
  T x;
endclass
class hl #(type T = int);
  pl #(T) p;
endclass
module top;
  hl #(bit) h;
endmodule
