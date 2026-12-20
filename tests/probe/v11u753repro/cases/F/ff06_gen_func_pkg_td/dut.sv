package p;
  typedef bit t_t[$];
endpackage
module top;
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    function automatic int f(input t_t x); return x.size() + i; endfunction
    int r;
    initial r = f({1'b1});
  end
endmodule
