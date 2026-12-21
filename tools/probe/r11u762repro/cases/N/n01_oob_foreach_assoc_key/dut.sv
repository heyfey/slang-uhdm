package p;
  class c #(type KEY_T=int);
    typedef KEY_T optional_keys[$];
    int m_hash[KEY_T];
    extern function optional_keys keys();
  endclass
  function c::optional_keys c::keys();
    foreach (m_hash[key])
      keys.push_back(key);
  endfunction
endpackage
module top;
  p::c#(int) h; initial h = new;
endmodule
