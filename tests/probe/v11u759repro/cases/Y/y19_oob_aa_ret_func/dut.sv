package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; typedef rb plain_t; endclass
  class rb; endclass
  class comp;
    extern function int f();
  endclass
  function int comp::f();
    rt::rsrc_q_t all[string];
    return 0;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
