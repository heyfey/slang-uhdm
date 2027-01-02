module m();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  parameter l = $clog2(Y);
  wire [l:0] w;
endmodule
module top();
  m u();
endmodule
