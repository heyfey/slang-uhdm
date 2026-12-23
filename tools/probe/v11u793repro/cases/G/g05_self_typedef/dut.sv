class nd #(type T = int);
  typedef nd #(T) self_t;
  T v;
  self_t nxt;
endclass
module top;
  nd #(int) n;
endmodule
