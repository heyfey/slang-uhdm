package p;
  class comp;
    typedef logic [7:0] byte_t;
    localparam byte_t FILL = 8'hA5;
  endclass

endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
