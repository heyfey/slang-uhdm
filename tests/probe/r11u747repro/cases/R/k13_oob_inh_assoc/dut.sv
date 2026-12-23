package p;
  virtual class c;
    typedef int ok_t[string];
  endclass
  class d extends c;
    extern function ok_t keys();
  endclass
  function d::ok_t d::keys();
    keys["a"] = 1;
    return keys;
  endfunction
endpackage
module top; endmodule
