package p;
  typedef bit [3:0] nib_t;
  class comp;
    typedef bit [1:0] mode_t;
    typedef logic [7:0] byte_t;
    localparam byte_t FILL = 8'hA5;
    byte_t data;
    function new();
      byte_t d;
      d = FILL;
      data = d;
    endfunction
    function byte_t mix(byte_t a, nib_t n);
      byte_t t;
      t = a ^ {n, n};
      return t;
    endfunction
  endclass
endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
