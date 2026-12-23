package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; typedef rb plain_t; endclass
  class rb; endclass
  class comp;
    extern function void f();
  endclass
  function void comp::f();
    rt::rsrc_q_t all[string];
    string n[$];
    n.delete();
  endfunction
endpackage
module top;
  p::comp h1, h2; initial begin h1 = new; h2 = new; end
endmodule
