package pk; parameter int unsigned W = $clog2(4); endpackage
module top import pk::*; #(parameter int unsigned N = 2) (output int o);
  logic [$clog2(W)-1:0] b = '1;
  assign o = int'(b);
endmodule
