typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  i u(.x(a));
  assign o = a[0];
endmodule
interface i(input t_t x);
endinterface
