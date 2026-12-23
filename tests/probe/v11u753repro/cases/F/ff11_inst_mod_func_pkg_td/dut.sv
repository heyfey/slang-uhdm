package p;
  typedef bit t_t[$];
endpackage
module m;
  import p::*;
  function automatic int f(input t_t x); return x.size(); endfunction
  int r;
  initial r = f({1'b1});
endmodule
module top;
  m u0();
  m u1();
endmodule
