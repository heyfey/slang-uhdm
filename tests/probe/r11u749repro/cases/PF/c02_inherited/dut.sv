module top ();
  virtual class B;
    typedef int int_t;
  endclass
  virtual class C extends B;
    pure virtual function void f(int_t v);
  endclass
endmodule
