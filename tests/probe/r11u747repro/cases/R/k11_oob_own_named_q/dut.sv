package p;
  class b; endclass
  class d;
    typedef b ok_t[$];
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    return keys;
  endfunction
endpackage
module top; endmodule
