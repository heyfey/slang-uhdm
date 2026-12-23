package p;
  class comp;
    typedef logic [7:0] byte_t;
    byte_t data;
    extern task set_data(byte_t v);
  endclass
  task comp::set_data(byte_t v);
    byte_t keep;
    keep = data;
    data = v ^ keep;
  endtask
endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
