module top ();
  class D;
  endclass
  typedef int base_t;
  virtual class C;
    typedef int unsigned int_t;
    pure virtual function void hello(int_t val);
  endclass
endmodule
