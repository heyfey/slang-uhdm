module top();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  wire [Y == 3:0] w;
endmodule
