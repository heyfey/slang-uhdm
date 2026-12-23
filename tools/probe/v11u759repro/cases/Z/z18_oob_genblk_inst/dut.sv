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
  for (genvar i = 0; i < 3; i++) begin : g
    p::comp h; initial h = new;
  end
endmodule
