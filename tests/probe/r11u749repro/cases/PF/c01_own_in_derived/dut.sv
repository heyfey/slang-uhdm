module top ();
  virtual class B;
  endclass
  virtual class C extends B;
    typedef int int_t;
    pure virtual function void f(int_t v);
  endclass
endmodule
