package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; endclass
  class rb; endclass
endpackage
module top;
  task automatic t();
    p::rt::rsrc_q_t all[string];
    string n[$];
    n.delete();
  endtask
  initial t();
endmodule
