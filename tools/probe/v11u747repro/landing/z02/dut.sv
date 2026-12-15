package p;
  class item; endclass
  virtual class cache_base;
    typedef item keys_t[$];
    typedef int  idx_t;
    pure virtual function keys_t keys();
    pure virtual function idx_t count();
  endclass
  class lru extends cache_base;
    typedef item kq_t[$];
    typedef item fixed_t[2];
    extern virtual function keys_t keys();
    extern virtual function idx_t count();
    extern function kq_t mine();
    extern function fixed_t pair();
    extern function item one();
    function kq_t inbody();
      kq_t r;
      return r;
    endfunction
  endclass
  function lru::keys_t lru::keys();
    keys_t r;
    return r;
  endfunction
  function lru::idx_t lru::count();
    return 0;
  endfunction
  function lru::kq_t lru::mine();
    kq_t r;
    return r;
  endfunction
  function lru::fixed_t lru::pair();
    fixed_t r;
    return r;
  endfunction
  function item lru::one();
    return null;
  endfunction
endpackage
module top;
  import p::*;
endmodule
