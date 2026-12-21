package p;
  typedef enum {
    A0,
    A1
  } e_t;
  parameter e_t P = A1;
  class c;
    extern task t(input e_t d);
  endclass
  task c::t(input e_t d);
  endtask
endpackage
module top;
  import p::*;
  c x;
  initial x = new;
endmodule
