package p;
  class comp;
    typedef logic [7:0] byte_t;
    byte_t data;
  endclass

endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
