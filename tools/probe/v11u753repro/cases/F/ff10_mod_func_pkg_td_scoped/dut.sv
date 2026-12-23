package p;
  typedef bit t_t[$];
endpackage
module top;
  function automatic int f(input p::t_t x); return x.size(); endfunction
  int r;
  initial r = f({1'b1});
endmodule
