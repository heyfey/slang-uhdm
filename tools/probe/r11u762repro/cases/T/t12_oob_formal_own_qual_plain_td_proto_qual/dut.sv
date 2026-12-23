package p;
  class node;
  endclass
  class cache;
    typedef node node_type;
    extern function void upd(cache::node_type n);
  endclass
  function void cache::upd(cache::node_type n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
