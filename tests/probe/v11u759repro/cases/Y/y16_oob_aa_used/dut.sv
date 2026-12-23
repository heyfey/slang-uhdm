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
    if (all.exists("a")) all.delete("a");
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
