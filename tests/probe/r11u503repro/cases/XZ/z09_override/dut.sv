module sub #(parameter int F = 0)(output int o);
  assign o = F;
endmodule
module top(output int o);
  sub #(.F(1'bz)) u(.o(o));
endmodule
