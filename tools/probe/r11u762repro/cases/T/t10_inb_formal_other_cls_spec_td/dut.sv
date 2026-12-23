package p;
  class node #(type K=int, type D=int);
  endclass
  class ns;
    typedef node#(int,int) node_type;
  endclass
  class cache #(type K=int, type D=int);
    virtual function void upd(ns::node_type n);
    endfunction
  endclass
endpackage
module top;
  p::cache#(int, int) c;
  initial c = new;
endmodule
