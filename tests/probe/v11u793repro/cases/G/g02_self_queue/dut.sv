class nd #(type T = int);
  T v;
  nd #(T) kids [$];
endclass
module top;
  nd #(int) n;
endmodule
