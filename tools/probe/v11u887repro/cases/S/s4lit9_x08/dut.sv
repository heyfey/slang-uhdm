module m();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  parameter l = Y == 3;
  wire [l:0] w;
endmodule
module top();
  m u();
endmodule
