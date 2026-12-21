package p;
  class node #(type K=int, type D=int);
  endclass
  class cache;
    typedef node#(int,int) node_type;
    extern virtual function void upd(node_type n);
  endclass
  function void cache::upd(cache::node_type n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
