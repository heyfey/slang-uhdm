package p;
  virtual class c #(type K = int);
    typedef K ok_t[$];
  endclass
  class d #(type K = int) extends c #(K);
    extern virtual function ok_t keys();
  endclass
  function d::ok_t d::keys();
    keys.push_back(1);
    return keys;
  endfunction
endpackage
module top; endmodule
