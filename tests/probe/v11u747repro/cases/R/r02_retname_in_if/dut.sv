package p;
  virtual class c;
    typedef int ok_t[$];
  endclass
  class d extends c;
    extern virtual function ok_t keys(bit x);
  endclass
  function d::ok_t d::keys(bit x);
    if (x) keys.push_back(1);
  endfunction
endpackage
module top; endmodule
