package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[$];
    task f(input t_t x); endtask
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
