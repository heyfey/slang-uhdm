package p;
  class comp;
    typedef logic [7:0] byte_t;
    function new();
      byte_t d;
      d = 8'h1;
    endfunction
  endclass

endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
