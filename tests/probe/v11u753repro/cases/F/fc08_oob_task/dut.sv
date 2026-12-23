package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[string];
    extern task f(ref t_t x);
    endclass
    task c::f(ref t_t x); endtask
    class dummy;
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
