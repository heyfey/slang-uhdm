module top ();
  interface class I1;
    typedef int T;
  endclass
  interface class I2 extends I1;
    typedef int T;
    pure virtual function void f(T a);
  endclass
endmodule
