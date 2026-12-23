package up;
  parameter int SB = 64;
  typedef logic signed [SB-1:0] bs_t;
  function automatic int f(bs_t v);
    return int'(v);
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  initial $display(up::f(5), ap::k);
endmodule
