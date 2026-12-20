package a;
  typedef bit t_t[$];
endpackage
package p;
  import a::*;
  function automatic int f(input t_t x); return x.size(); endfunction
endpackage
module top;
  import p::*;
  int r;
  initial r = f({1'b1});
endmodule
