package p;
  virtual class c;
    typedef int ok_t[$];
  endclass
  class d extends c;
    extern virtual function ok_t k1();
    extern virtual function ok_t k2();
  endclass
  function d::ok_t d::k1();
    return k1;
  endfunction
  function d::ok_t d::k2();
    return k2;
  endfunction
endpackage
module top; endmodule
