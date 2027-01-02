module m();
  parameter l = 1;
  wire [l:0] w;
endmodule
module top();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  m u();
  defparam u.l = $clog2(Y);
endmodule
