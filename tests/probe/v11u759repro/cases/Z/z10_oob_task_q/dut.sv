package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; typedef rb plain_t; endclass
  class rb; endclass
  class comp;
    extern task f();
  endclass
  task comp::f();
    rt::rsrc_q_t all[$];
    string n[$];
    n.delete();
  endtask
endpackage
module top;
  p::comp h; initial h = new;
endmodule
