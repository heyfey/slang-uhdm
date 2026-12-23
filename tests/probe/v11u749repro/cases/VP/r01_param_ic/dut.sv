module top ();
  interface class I #(type X = int);
    typedef int T;
    pure virtual function void f(T a);
  endclass
endmodule
