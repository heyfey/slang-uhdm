module top ();
  virtual class C;
    typedef int T;
    typedef logic [3:0] V;
    pure virtual function void f(T a, int b, V c, T d);
  endclass
endmodule
