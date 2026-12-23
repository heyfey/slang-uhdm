package p;
  class node; int id; endclass
  class c;
    typedef bit t_t[string];
    bit m[string];
    function void f(ref t_t x); foreach (x[s]) m[s] = x[s]; endfunction
  endclass
endpackage
module top;
  import p::*;
  c h;
  initial h = new;
endmodule
