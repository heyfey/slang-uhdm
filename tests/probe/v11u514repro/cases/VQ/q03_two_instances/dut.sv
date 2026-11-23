module m;
  interface class A #(type T = int);
  endclass
endmodule
module top;
  m u1();
  m u2();
endmodule
