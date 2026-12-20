package p;
  typedef class rb;
  class qq #(type T=int);
    typedef qq#(T) this_type;
  endclass
  class rt; typedef qq#(rb) rsrc_q_t; endclass
  class rb; endclass
  class comp;
    int all;
    extern function void f();
    function void g(); all = 1; endfunction
  endclass
  function void comp::f();
    rt::rsrc_q_t all[string];
    string n[$];
    n.delete();
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
