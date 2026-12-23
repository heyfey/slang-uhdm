package p;
  typedef logic [7:0] byte_t;
  byte_t mem[$];
  class base;
    function byte_t first();
      return mem[0];
    endfunction
  endclass
endpackage
module top;
  import p::*;
  base b = new;
endmodule
