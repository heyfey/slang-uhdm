package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; typedef rb plain_t; endclass
  class rb; endclass
endpackage
package p2;
  class comp;
    extern function void f();
  endclass
  function void comp::f();
    p::rt::rsrc_q_t all[string];
    string n[$];
    n.delete();
  endfunction
endpackage
module top;
  p2::comp h; initial h = new;
endmodule
