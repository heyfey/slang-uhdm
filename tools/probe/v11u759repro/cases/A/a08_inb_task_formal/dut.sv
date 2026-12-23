package p;
  class comp;
    typedef logic [7:0] byte_t;
    task set_data(byte_t v);
    endtask
  endclass

endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
