package p;
  class lru #(type K=int);
    typedef K optional_keys[$];
    protected int m_hash[K];
    extern function optional_keys keys();
  endclass
  function lru::optional_keys lru::keys();
    foreach (m_hash[key]) keys.push_back(key);
    return keys;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
