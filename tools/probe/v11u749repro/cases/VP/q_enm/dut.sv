module top ();
  virtual class C;
    typedef enum { A, B } T;
    pure virtual function void f(T a);
  endclass
endmodule
