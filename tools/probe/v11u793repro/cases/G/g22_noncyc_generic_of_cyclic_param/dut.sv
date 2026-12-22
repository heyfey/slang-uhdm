class nd #(type T = int);
  nd #(T) nxt;
endclass
class pl #(type T = int);
  T x;
endclass
module top;
  pl #(nd #(int)) p;
endmodule
