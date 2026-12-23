package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    bit r;
    extern task t();
  endclass
  task comp::t();
    r = (detail != LOW);
  endtask
endpackage
module top;
  p::comp h; initial h = new;
endmodule
