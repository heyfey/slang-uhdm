class nd #(type T = int);
  T v;
  nd #(T) kids [2];
endclass
module top;
  nd #(int) n;
endmodule
