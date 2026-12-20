package p;
  typedef bit t_t[4];
  function automatic int f(input t_t x); return x[0]; endfunction
endpackage
module top;
  import p::*;
  int r;
  initial r = f('{default: 1'b1});
endmodule
