package p;
  virtual class a;
    typedef int ok_t[$];
  endclass
  virtual class b extends a; endclass
  class d extends b;
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    return keys;
  endfunction
endpackage
module top; endmodule
