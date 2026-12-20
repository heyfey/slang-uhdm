package p;
  class qq #(type T=int); endclass
  class rt; typedef qq#(int) rsrc_q_t; endclass
  class comp;
    function void f();
      rt::rsrc_q_t all[string];
    endfunction
  endclass
endpackage
module top;
  p::comp h; initial h = new;
endmodule
