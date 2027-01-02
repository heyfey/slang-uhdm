typedef logic [3:0] t_t;
module t(input [3:0] a, output o);
  if (1) begin : g
    s u(.x(a), .o(o));
  end
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
