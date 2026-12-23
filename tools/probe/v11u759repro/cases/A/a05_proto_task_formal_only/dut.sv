package p;
  class comp;
    typedef logic [7:0] byte_t;
    extern task set_data(byte_t v);
  endclass
  task comp::set_data(byte_t v);
  endtask
endpackage
module top;
  import p::*;
  comp c;
  initial c = new;
endmodule
