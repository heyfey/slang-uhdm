module m;
  interface class A #(type T = logic);
  endclass
  interface class B #(type T = int);
  endclass
  interface class C #(type T = shortint);
  endclass
endmodule
module top;
  m u();
endmodule
