package p;
  virtual class c #(type K = int);
    typedef K ok_t[$];
    pure virtual function ok_t keys();
  endclass
  class d #(type K = int) extends c #(K);
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    ok_t r;
    return r;
  endfunction
endpackage
module top; endmodule
