package p;
  class b; endclass
  virtual class c;
    typedef b ok_t[$];
    pure virtual function ok_t keys();
  endclass
endpackage
module top; endmodule
