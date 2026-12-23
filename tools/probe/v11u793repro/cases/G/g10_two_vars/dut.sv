class nd #(type T = int);
  nd #(T) nxt;
endclass
class pl #(type T = int);
  T x;
endclass
class hl #(type T = int);
  pl #(T) p;
endclass
module top;
  nd #(int) n;
  hl #(bit) h;
endmodule
