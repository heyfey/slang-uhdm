module top();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  wire [$clog2(Y):0] w;
endmodule
