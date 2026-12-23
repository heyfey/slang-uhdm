class c #(type T = int);
  T v;
endclass
module top;
  c #(int) a; c #(byte) b; c #(int) a2;
  initial begin a = new; b = new; a2 = new; a.v = 1; b.v = 2; end
endmodule
