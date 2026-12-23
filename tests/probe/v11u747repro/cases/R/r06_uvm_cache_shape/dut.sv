package p;
  virtual class cache #(type K = int);
    typedef K optional_keys[$];
    pure virtual function optional_keys keys();
  endclass
  class lru #(type K = int) extends cache #(K);
    extern virtual function optional_keys keys();
  endclass
  function lru::optional_keys lru::keys();
    K k;
    keys.push_back(k);
  endfunction
endpackage
module top; endmodule
