package p;
  class node #(type K=int, type D=int);
  endclass
  class cache #(type K=int, type D=int);
    typedef node#(K,D) node_type;
    virtual function void upd(cache::node_type n);
    endfunction
  endclass
endpackage
module top;
  p::cache#(int, int) c;
  initial c = new;
endmodule
