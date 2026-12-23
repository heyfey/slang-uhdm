package p;
  class qq #(type T=int); endclass
  class rt; typedef qq#(int) rsrc_q_t; endclass
  class comp;
    extern function void f();
  endclass
  function void comp::f();
    rt::rsrc_q_t all[2];
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
