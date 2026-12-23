module sub #(parameter int F = 0)(output int o);
  assign o = F;
endmodule
module top(output int o, output int p);
  sub #(.F(4'b1010)) u(.o(o));
  sub #(.F(4'sb1010)) v(.o(p));
endmodule
