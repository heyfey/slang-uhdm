package p;
  class comp;
    typedef logic [7:0] byte_t;
    function byte_t mix(byte_t a);
      byte_t t;
      t = a;
      return t;
    endfunction
  endclass

endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
