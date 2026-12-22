class nd #(type T = int);
  nd #(T) nxt;
endclass
class pl #(type T = int);
  T x;
endclass
class hl #(type T = int);
  nd #(T) c;
  pl #(T) p;
endclass
module top;
  hl #(bit) h;
endmodule
