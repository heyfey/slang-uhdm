package p;
  virtual class c;
    typedef int ok_t[$];
  endclass
  class d extends c;
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    return keys;
  endfunction
endpackage
module top;
  import p::*;
endmodule
