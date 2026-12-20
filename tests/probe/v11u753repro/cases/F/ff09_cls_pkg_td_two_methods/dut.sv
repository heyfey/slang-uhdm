package p;
  typedef int t_t[string];
  class c;
    t_t m;
    function void f(input t_t x); endfunction
    extern task g(ref t_t y);
  endclass
  task c::g(ref t_t y); endtask
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
