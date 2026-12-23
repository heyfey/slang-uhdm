module top ();
  class D;
  endclass
  typedef int base_t;
  virtual class C;
    typedef bit [7:0] int_t;
    virtual function void hello(int_t val);
    endfunction
  endclass
endmodule
