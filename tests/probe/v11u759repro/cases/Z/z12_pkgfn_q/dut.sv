package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; typedef rb plain_t; endclass
  class rb; endclass
  function automatic void f();
    rt::rsrc_q_t all[$];
    string n[$];
    n.delete();
  endfunction
endpackage
module top;
  initial p::f();
endmodule
