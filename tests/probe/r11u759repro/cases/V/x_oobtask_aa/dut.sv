package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; endclass
  class rb; endclass
  class comp;
    extern task t();
  endclass
  task comp::t();
    rt::rsrc_q_t all[string];
    string n[$];
    n.delete();
  endtask
endpackage
module top;
  p::comp h; initial h = new;
endmodule
