package p;
  virtual class c #(type K = int);
    typedef K ok_t[$];
    pure virtual function ok_t keys();
  endclass
  class d #(type K = int) extends c #(K);
    virtual function ok_t keys();
      ok_t r;
      return r;
    endfunction
  endclass
endpackage
module top; endmodule
