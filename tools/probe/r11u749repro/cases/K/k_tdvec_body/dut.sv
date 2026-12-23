module top ();
  class D;
  endclass
  typedef int base_t;
  virtual class C;
    typedef logic [1:0] e_t;
    typedef e_t [3:0] int_t;
    virtual function void hello(int_t val);
    endfunction
  endclass
endmodule
