class C #(type T = int);
  virtual undef_if v;
  T t;
endclass
module top;
  C #(byte) c;
endmodule
