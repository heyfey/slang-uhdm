package p;
  typedef bit t_t[$];
  function automatic int f(input t_t x, ref t_t y); return x.size() + y.size(); endfunction
  function automatic int g(output t_t z); z = {}; return 0; endfunction
endpackage
module top;
  import p::*;
endmodule
