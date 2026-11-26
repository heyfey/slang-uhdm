package pkg;
  parameter int N = 5;
endpackage
module top(output int a);
  function automatic int dbl(int x); return 2 * x; endfunction
  assign a = dbl(pkg::N);
endmodule
