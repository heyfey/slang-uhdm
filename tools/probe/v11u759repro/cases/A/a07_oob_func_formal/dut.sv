package p;
  class comp;
    typedef logic [7:0] byte_t;
    extern function void set_f(byte_t v);
  endclass
  function void comp::set_f(byte_t v);
  endfunction
endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
