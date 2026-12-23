module top ();
  class D;
  endclass
  typedef int base_t;
  virtual class C;
    typedef base_t int_t;
    pure virtual function void hello(int_t val);
  endclass
endmodule
