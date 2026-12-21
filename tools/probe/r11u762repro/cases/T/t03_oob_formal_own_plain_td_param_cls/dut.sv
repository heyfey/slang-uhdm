package p;
  class node;
  endclass
  class cache #(type K=int, type D=int);
    typedef node node_type;
    extern virtual function void upd(node_type n);
  endclass
  function void cache::upd(cache::node_type n);
  endfunction
endpackage
module top;
  p::cache#(int, int) c;
  initial c = new;
endmodule
