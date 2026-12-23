package p;
  class cache;
    typedef byte b_t;
    typedef integer i_t;
    typedef logic l_t;
    b_t mb;
    i_t mi;
    l_t ml;
  endclass
endpackage
module top;
  p::cache l1, l2;
  initial begin l1 = new; l2 = new; end
endmodule
