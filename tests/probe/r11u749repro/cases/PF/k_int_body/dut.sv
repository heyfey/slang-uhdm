module top ();
  class D;
  endclass
  typedef int base_t;
  virtual class C;
    typedef int int_t;
    virtual function void hello(int_t val);
    endfunction
  endclass
endmodule
