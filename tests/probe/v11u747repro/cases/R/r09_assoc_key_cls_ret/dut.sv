package p;
  virtual class c;
    typedef bit ok_t[c];
  endclass
  class d extends c;
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    return keys;
  endfunction
endpackage
module top; endmodule
