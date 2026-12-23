package p;
  virtual class c;
    typedef int ok_t[$];
  endclass
  class d extends c;
    extern protected function ok_t keys();
  endclass
  function d::ok_t d::keys();
    ok_t r;
    return r;
  endfunction
endpackage
module top; endmodule
