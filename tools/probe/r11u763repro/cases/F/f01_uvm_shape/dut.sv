package p;
  virtual class cache #(type K=int, type D=int);
    typedef K optional_keys[$];
    pure virtual function optional_keys keys();
  endclass
  class node #(type K=int, type D=int);
    D data;
  endclass
  class lru #(type K=int, type D=int) extends cache#(K,D);
    typedef node#(K,D) node_type;
    extern virtual function optional_keys keys();
    protected node_type m_hash[K];
  endclass
  function lru::optional_keys lru::keys();
    foreach (m_hash[key])
      begin
        keys.push_back(key);
      end
    return keys;
  endfunction
endpackage
module top;
  p::lru#(int,int) l;
  initial l = new;
endmodule
