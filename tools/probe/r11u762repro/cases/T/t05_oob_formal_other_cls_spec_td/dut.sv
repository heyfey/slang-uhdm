package p;
  class node #(type K=int, type D=int);
  endclass
  class ns;
    typedef node#(int,int) node_type;
  endclass
  class cache #(type K=int, type D=int);
    extern virtual function void upd(ns::node_type n);
  endclass
  function void cache::upd(ns::node_type n);
  endfunction
endpackage
module top;
  p::cache#(int, int) c;
  initial c = new;
endmodule
